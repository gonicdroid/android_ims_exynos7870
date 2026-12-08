.class public Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;
.super Lcom/sec/internal/ims/settings/ImsServiceSwitch;
.source "ImsServiceSwitchBase.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 44
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitch;-><init>()V

    .line 42
    const-class v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    .line 46
    iput p2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "created"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    const/16 v3, 0xc8

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->isCscFeatureChanged(Landroid/content/Context;)Z

    move-result v0

    .line 52
    .local v0, "cscUpdated":Z
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->initSwitchPref(Z)V

    .line 53
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->migrationCountryCode()V

    .line 59
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->registerEventListener()V

    .line 61
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->dumpServiceSwitch()V

    .line 62
    return-void
.end method

.method private getRcsUserSettingSpKeyName()Ljava/lang/String;
    .locals 4

    .line 691
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 692
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    .line 693
    .local v1, "imsi":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getVideoSpKeyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "simMno"    # Ljava/lang/String;

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VILTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getVoLteSpKeyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "simMno"    # Ljava/lang/String;

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private migrationCountryCode()V
    .locals 12

    .line 163
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 166
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "countryCodeMigration"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 167
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string v3, "migrationCountryCode: already done before."

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 168
    return-void

    .line 171
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 172
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 173
    .local v3, "old":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 174
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 175
    .local v6, "obj":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    .line 176
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 177
    .local v7, "oldKey":Ljava/lang/String;
    invoke-static {v7}, Lcom/sec/internal/ims/util/Mno;->convertContryCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 179
    .local v8, "newKey":Ljava/lang/String;
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 180
    move-object v9, v6

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-interface {v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 181
    invoke-interface {v2, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 182
    iget-object v9, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "migrationCountryCode: ["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ": "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, "]"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 185
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v6    # "obj":Ljava/lang/Object;
    .end local v7    # "oldKey":Ljava/lang/String;
    .end local v8    # "newKey":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 187
    :cond_2
    const/4 v4, 0x1

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 188
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 189
    return-void
.end method


# virtual methods
.method public doInit()V
    .locals 2

    .line 635
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "doInit from ImsSettings"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->init()V

    .line 637
    return-void
.end method

.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 7
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 698
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 700
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->increaseIndent()V

    .line 701
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Last state of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ">:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 702
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->increaseIndent()V

    .line 703
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mVoLteEnabled ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "], mRcsEnabled ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 705
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, " = "

    const-string v4, "> "

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 706
    .local v2, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 707
    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    goto :goto_0

    .line 709
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 710
    .restart local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 711
    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    goto :goto_1

    .line 712
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->decreaseIndent()V

    .line 713
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->decreaseIndent()V

    .line 714
    return-void
.end method

.method public enable(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 518
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 521
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 525
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 529
    return-void
.end method

.method public enable(Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 532
    .local p1, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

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

    .line 533
    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 534
    .local v2, "key":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 536
    .local v3, "value":Ljava/lang/Boolean;
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 537
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 541
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "enable: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 545
    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/Boolean;
    goto :goto_0

    .line 546
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 547
    return-void
.end method

.method public enableRcs(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableRcs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    iput-boolean p1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    .line 602
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 603
    return-void
.end method

.method public enableVoLte(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableVoLte: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    iput-boolean p1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    .line 589
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 590
    return-void
.end method

.method public getDefaultMessageApp()Ljava/lang/String;
    .locals 6

    .line 717
    const-string v0, "]"

    const-string v1, "["

    const/4 v2, 0x0

    .line 719
    .local v2, "smsApplication":Ljava/lang/String;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    .line 722
    goto :goto_0

    .line 720
    :catch_0
    move-exception v3

    .line 721
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Failed to getDefaultSmsPackage: "

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 723
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDefaultMessageApp : ["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    return-object v2
.end method

.method public getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "simMno"    # Ljava/lang/String;

    .line 367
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

    .line 358
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 359
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 361
    .local v1, "spVal":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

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

    .line 363
    return v1
.end method

.method public getRcsUserSetting()I
    .locals 5

    .line 679
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getRcsUserSettingSpKeyName()Ljava/lang/String;

    move-result-object v0

    .line 680
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 681
    .local v1, "spVal":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRcsUserSetting SP: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 682
    return v1
.end method

.method public getVideoCallType(Ljava/lang/String;)I
    .locals 6
    .param p1, "simMno"    # Ljava/lang/String;

    .line 641
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getVideoSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 642
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 643
    .local v1, "spVal":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getVideoCallType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    return v1
.end method

.method public getVoiceCallType(Ljava/lang/String;)I
    .locals 6
    .param p1, "simMno"    # Ljava/lang/String;

    .line 660
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getVoLteSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 661
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v0, v4}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 662
    .local v1, "spVal":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getVoiceCallType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 663
    return v1
.end method

.method public init()V
    .locals 19

    .line 193
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "init:"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 v1, 0x0

    .line 196
    .local v1, "isLabSimCard":Z
    const/4 v4, 0x0

    .line 198
    .local v4, "isSimLoaded":Z
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->MOCK_MNO_PROPERTY:Ljava/lang/String;

    const-string v6, ""

    invoke-static {v5, v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 199
    .local v5, "operator":Ljava/lang/String;
    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v6

    .line 200
    .local v6, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v7

    .line 201
    .local v7, "tm":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    iget v8, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState(I)I

    move-result v8

    .line 202
    .local v8, "simState":I
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    if-eqz v9, :cond_1

    if-eqz v8, :cond_1

    if-eq v8, v10, :cond_1

    .line 205
    if-nez v6, :cond_0

    .line 208
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "init: Not SIM ready yet."

    invoke-static {v9, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-interface {v7}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 211
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v5

    .line 212
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isLabSimCard()Z

    move-result v1

    .line 213
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v4

    .line 218
    :cond_1
    :goto_0
    const/4 v9, 0x1

    .line 219
    .local v9, "cscVolteEnabled":Z
    const/4 v12, 0x1

    .line 222
    .local v12, "cscLteVideoCallEnabled":Z
    const/4 v13, 0x1

    .line 224
    .local v13, "cscRcsEnabled":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-nez v14, :cond_6

    .line 225
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v14

    const-string v10, "GCF"

    invoke-virtual {v10, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 226
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    if-nez v1, :cond_4

    if-eqz v4, :cond_4

    .line 228
    const-string v10, "45001"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->getVSimOperator()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 231
    iget-object v10, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v10, v6}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v10

    .line 232
    .local v10, "cscImsSettings":Landroid/content/ContentValues;
    if-nez v10, :cond_2

    .line 233
    iget-object v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v15, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    move/from16 v16, v1

    .end local v1    # "isLabSimCard":Z
    .local v16, "isLabSimCard":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v4

    .end local v4    # "isSimLoaded":Z
    .local v17, "isSimLoaded":Z
    const-string v4, "init: No ImsSettings in CSC for ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v6

    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v18, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v6, "]. VoLTE and Video related switches are turned off."

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v15, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 235
    const/4 v12, 0x0

    .line 236
    const/4 v9, 0x0

    .line 237
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]. RCS switch off."

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v6, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 239
    const/4 v13, 0x0

    .line 240
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    .line 242
    const/high16 v1, 0x10030000

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",OFF ALL SW"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_1

    .line 232
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    .restart local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_2
    move/from16 v16, v1

    move/from16 v17, v4

    move-object/from16 v18, v6

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_1

    .line 228
    .end local v10    # "cscImsSettings":Landroid/content/ContentValues;
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    .restart local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_3
    move/from16 v16, v1

    move/from16 v17, v4

    move-object/from16 v18, v6

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_1

    .line 226
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    .restart local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_4
    move/from16 v16, v1

    move/from16 v17, v4

    move-object/from16 v18, v6

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_1

    .line 225
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    .restart local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_5
    move/from16 v16, v1

    move/from16 v17, v4

    move-object/from16 v18, v6

    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_1

    .line 224
    .end local v16    # "isLabSimCard":Z
    .end local v17    # "isSimLoaded":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v1    # "isLabSimCard":Z
    .restart local v4    # "isSimLoaded":Z
    .restart local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_6
    move/from16 v16, v1

    move/from16 v17, v4

    move-object/from16 v18, v6

    .line 246
    .end local v1    # "isLabSimCard":Z
    .end local v4    # "isSimLoaded":Z
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v16    # "isLabSimCard":Z
    .restart local v17    # "isSimLoaded":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :goto_1
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v6, "mmtel"

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v6, "mmtel-video"

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string/jumbo v6, "smsip"

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string/jumbo v6, "ss"

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v6, "cdpn"

    invoke-interface {v1, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v11}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 255
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    .line 256
    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mSsEnabled:Z

    goto :goto_2

    .line 258
    :cond_7
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    .line 259
    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mSsEnabled:Z

    .line 262
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init: rcse="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "options"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "presence"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "im"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ft"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ft_http"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "slm"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "lastseen"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "is"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "vs"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "euc"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "chatbot-communication"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "gls"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "profile"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "ec"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    iget-object v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1, v11}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 281
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    .line 284
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 286
    const v1, 0x1003000f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",INIT SW:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    const-string v3, "1_"

    const-string v4, "0_"

    if-eqz v9, :cond_9

    move-object v6, v3

    goto :goto_3

    :cond_9
    move-object v6, v4

    :goto_3
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v12, :cond_a

    move-object v6, v3

    goto :goto_4

    :cond_a
    move-object v6, v4

    :goto_4
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    if-eqz v13, :cond_b

    goto :goto_5

    :cond_b
    move-object v3, v4

    :goto_5
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 286
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 289
    return-void
.end method

.method protected initSwitchPref(Z)V
    .locals 4
    .param p1, "updated"    # Z

    .line 115
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 118
    .local v0, "newSp":Landroid/content/SharedPreferences;
    const-string/jumbo v1, "volte"

    if-eqz p1, :cond_1

    .line 119
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 120
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->migrationSharedPreferences(Landroid/content/SharedPreferences;)V

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->init()V

    .line 123
    return-void

    .line 126
    :cond_1
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 127
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->load()V

    goto :goto_0

    .line 129
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->init()V

    .line 131
    :goto_0
    return-void
.end method

.method public isCscFeatureChanged(Landroid/content/Context;)Z
    .locals 16
    .param p1, "ctx"    # Landroid/content/Context;

    .line 69
    move-object/from16 v0, p0

    iget v1, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const-string v4, "imsfeature"

    invoke-static {v1, v2, v4, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 71
    .local v1, "spFeature":Landroid/content/SharedPreferences;
    const/4 v2, 0x1

    .line 72
    .local v2, "volte":I
    const/4 v4, 0x1

    .line 73
    .local v4, "rcs":I
    const/4 v5, 0x1

    .line 75
    .local v5, "video":I
    const-string/jumbo v6, "volte"

    invoke-interface {v1, v6}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_0

    .line 76
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "simSlot["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] isCscFeatureChanged: Making new shared preference."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->updateCscFeature(Landroid/content/SharedPreferences;III)V

    .line 78
    return v8

    .line 81
    :cond_0
    const/4 v7, -0x1

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 82
    .local v6, "spVolte":I
    const-string/jumbo v9, "rcs"

    invoke-interface {v1, v9, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 83
    .local v9, "spRcs":I
    const-string/jumbo v10, "videocall"

    invoke-interface {v1, v10, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 85
    .local v7, "spVideo":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "]"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "VoLTE: SP["

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "ON"

    const-string v15, "OFF"

    if-ne v6, v8, :cond_1

    move-object v3, v14

    goto :goto_0

    :cond_1
    move-object v3, v15

    :goto_0
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] CSC["

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    if-ne v2, v8, :cond_2

    move-object v8, v14

    goto :goto_1

    :cond_2
    move-object v8, v15

    :goto_1
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "], Video: SP["

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    move-object v8, v14

    goto :goto_2

    :cond_3
    move-object v8, v15

    :goto_2
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    const/4 v8, 0x1

    if-ne v5, v8, :cond_4

    move-object v8, v14

    goto :goto_3

    :cond_4
    move-object v8, v15

    :goto_3
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "], RCS: SP["

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    const/4 v8, 0x1

    if-ne v9, v8, :cond_5

    move-object v8, v14

    goto :goto_4

    :cond_5
    move-object v8, v15

    :goto_4
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    const/4 v3, 0x1

    if-ne v4, v3, :cond_6

    goto :goto_5

    :cond_6
    move-object v14, v15

    :goto_5
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 85
    invoke-static {v10, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    if-ne v6, v2, :cond_8

    if-ne v9, v4, :cond_8

    if-eq v5, v7, :cond_7

    goto :goto_6

    .line 96
    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "isCscFeatureChanged : false"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    const/4 v3, 0x0

    return v3

    .line 93
    :cond_8
    :goto_6
    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->updateCscFeature(Landroid/content/SharedPreferences;III)V

    .line 94
    const/4 v3, 0x1

    return v3
.end method

.method public isDefaultMessageAppInUse()Z
    .locals 7

    .line 607
    const-string v0, "]"

    const-string v1, "["

    const/4 v2, 0x0

    .line 608
    .local v2, "smsApplication":Ljava/lang/String;
    const/4 v3, 0x1

    .line 610
    .local v3, "result":Z
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v4

    .line 613
    goto :goto_0

    .line 611
    :catch_0
    move-exception v4

    .line 612
    .local v4, "e":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Failed to getDefaultSmsPackage: "

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 615
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_0
    if-nez v2, :cond_0

    .line 616
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "sms_default_application"

    invoke-static {v4, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 617
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "smsApplication is null check from Settings : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    :cond_0
    if-nez v2, :cond_1

    .line 621
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "smsApplication is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    const/4 v3, 0x0

    goto :goto_1

    .line 624
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 625
    .local v4, "samsungPackage":Ljava/lang/String;
    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    .line 628
    .end local v4    # "samsungPackage":Ljava/lang/String;
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isDefaultMessageAppInUse : Result ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] Name ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    return v3
.end method

.method public isEnabled(Ljava/lang/String;)Z
    .locals 3
    .param p1, "service"    # Ljava/lang/String;

    .line 563
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 565
    const-string/jumbo v0, "ss"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 566
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mSsEnabled:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    return v1

    .line 568
    :cond_2
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    return v1

    .line 571
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 572
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    move v1, v2

    :goto_2
    return v1

    .line 574
    :cond_6
    return v2
.end method

.method public isImsEnabled()Z
    .locals 1

    .line 558
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->isVoLteEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->isRcsEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isRcsEnabled()Z
    .locals 1

    .line 594
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    return v0
.end method

.method public isVoLteEnabled()Z
    .locals 3

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isVoLteEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    return v0
.end method

.method protected load()V
    .locals 9

    .line 292
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 294
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v1

    .line 295
    .local v1, "volteServices":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v3

    .line 296
    .local v3, "rcsServices":[Ljava/lang/String;
    array-length v4, v1

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v1, v5

    .line 297
    .local v6, "service":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .end local v6    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 299
    :cond_0
    array-length v4, v3

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 300
    .restart local v6    # "service":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    .end local v6    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 303
    :cond_1
    const-string/jumbo v4, "volte"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    .line 304
    const-string/jumbo v4, "rcs"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    .line 305
    const-string/jumbo v4, "ss"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mSsEnabled:Z

    .line 307
    const-string v2, "chatbot-communication"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 308
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "load: new switch chatbot-communication being set to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    iget-boolean v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->persist()V

    .line 314
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->dumpServiceSwitch()V

    .line 315
    const v2, 0x10030010

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",LOAD:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getSwitchDump()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 316
    return-void
.end method

.method public migrationSharedPreferences(Landroid/content/SharedPreferences;)V
    .locals 10
    .param p1, "newSp"    # Landroid/content/SharedPreferences;

    .line 134
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 136
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v2, -0x1

    const/4 v3, 0x0

    const-string v4, "imsswitch"

    invoke-static {v2, v1, v4, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 138
    .local v1, "oldSp":Landroid/content/SharedPreferences;
    iget-object v4, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v5, "imsfeature"

    invoke-static {v2, v4, v5, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 141
    .local v2, "oldftSp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v3

    .line 142
    .local v3, "old":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 143
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 144
    .local v6, "obj":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_0

    .line 145
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v8, v6

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 146
    :cond_0
    instance-of v7, v6, Ljava/lang/Boolean;

    if-eqz v7, :cond_2

    .line 147
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    const-string v8, "ipme"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 148
    iget-object v7, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 149
    move-object v8, v6

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    .line 148
    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 151
    :cond_1
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v8, v6

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 154
    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Wrong type: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 156
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v6    # "obj":Ljava/lang/Object;
    :goto_1
    goto :goto_0

    .line 158
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    return-void
.end method

.method protected persist()V
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WorldReadableFiles"
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "persist."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget v0, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string v3, "imsswitch"

    invoke-static {v0, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 324
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 326
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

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

    .line 327
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 328
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    goto :goto_0

    .line 330
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 331
    .restart local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 332
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Boolean;>;"
    goto :goto_1

    .line 334
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "load: volte ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "], rcs ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    const-string/jumbo v3, "volte"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 338
    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    const-string/jumbo v3, "rcs"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 339
    iget-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mSsEnabled:Z

    const-string/jumbo v3, "ss"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 340
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 342
    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    .line 343
    const-string v4, "content://com.sec.ims.settings/imsswitch"

    invoke-static {v4, v3}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v3

    .line 342
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 344
    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    .line 345
    const-string v5, "content://com.sec.ims.settings/imsswitch/mmtel"

    invoke-static {v5, v3}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v3

    .line 344
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 346
    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    .line 347
    const-string v5, "content://com.sec.ims.settings/imsswitch/mmtel-video"

    invoke-static {v5, v3}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v3

    .line 346
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 348
    return-void
.end method

.method public registerEventListener()V
    .locals 0

    .line 66
    return-void
.end method

.method public setIpmeStatus(Ljava/lang/String;I)Z
    .locals 4
    .param p1, "simMno"    # Ljava/lang/String;
    .param p2, "ipmeStatus"    # I

    .line 351
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getIpmeSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 352
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    invoke-static {v1, v2, v3, v0, p2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 353
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] setIpmeStatus: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 354
    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setRcsUserSetting(I)V
    .locals 4
    .param p1, "rcsUserSetting"    # I

    .line 686
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getRcsUserSettingSpKeyName()Ljava/lang/String;

    move-result-object v0

    .line 687
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    invoke-static {v1, v2, v3, v0, p1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 688
    return-void
.end method

.method public setVideoCallType(Ljava/lang/String;I)V
    .locals 4
    .param p1, "simMno"    # Ljava/lang/String;
    .param p2, "videoCallType"    # I

    .line 649
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getVideoSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 650
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    invoke-static {v1, v2, v3, v0, p2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 651
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] setVideoCallType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 652
    return-void
.end method

.method public setVoiceCallType(Ljava/lang/String;I)V
    .locals 4
    .param p1, "simMno"    # Ljava/lang/String;
    .param p2, "voiceCallType"    # I

    .line 668
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->getVoLteSpKeyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 669
    .local v0, "spKey":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v3, "imsswitch"

    invoke-static {v1, v2, v3, v0, p2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 670
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] setVoiceCallType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 671
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 551
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Simslot["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] ImsServiceSwitch mRcsEnabled ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "], mVoLteEnabled ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "], mVolteServiceSwitch ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVolteServiceSwitch:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "], mRcsServiceSwitch ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsServiceSwitch:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unregisterObserver()V
    .locals 0

    .line 728
    return-void
.end method

.method protected updateCscFeature(Landroid/content/SharedPreferences;III)V
    .locals 4
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "volte"    # I
    .param p3, "rcs"    # I
    .param p4, "videoCall"    # I

    .line 101
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 102
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    if-nez v0, :cond_0

    .line 103
    return-void

    .line 106
    :cond_0
    const-string/jumbo v1, "volte"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 107
    const-string/jumbo v1, "rcs"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 108
    const-string/jumbo v1, "videocall"

    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 109
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 110
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simSlot["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] updateCscFeature: VoLTE ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "], Video ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "], Rcs ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method public updateServiceSwitch(Landroid/content/ContentValues;)V
    .locals 36
    .param p1, "mnoinfo"    # Landroid/content/ContentValues;

    .line 372
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string/jumbo v4, "updateServiceSwitch:"

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 374
    const-string v2, "hassim"

    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 375
    .local v2, "hasSIM":Z
    iget v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 376
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->isLabSimCard()Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v4

    goto :goto_0

    :cond_0
    move v8, v6

    .line 377
    .local v8, "isLabSimCard":Z
    :goto_0
    iget-object v9, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v10, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "updateServiceSwitch: isLabSimCard ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, "]"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 379
    const-string v9, "CscImsSettings"

    invoke-virtual {v1, v9}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    .line 380
    .local v9, "cscImsSettings":Ljava/lang/Integer;
    if-nez v9, :cond_1

    .line 381
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 383
    :cond_1
    if-eqz v2, :cond_16

    const/4 v10, 0x3

    if-eqz v8, :cond_2

    .line 384
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-eq v11, v4, :cond_2

    .line 385
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-eq v11, v10, :cond_2

    move/from16 v17, v2

    move-object/from16 v18, v3

    move/from16 v19, v8

    move-object/from16 v20, v9

    goto/16 :goto_a

    .line 393
    :cond_2
    const-string v11, "mnoname"

    invoke-virtual {v1, v11}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 394
    .local v13, "mnoname":Ljava/lang/String;
    invoke-static {v13}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    .line 395
    .local v14, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v15, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateMno: hasSIM:"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", cscImsSettings:"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v6, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 397
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x1

    if-eq v4, v6, :cond_3

    .line 398
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x3

    if-eq v4, v6, :cond_3

    .line 399
    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string v6, "can not find a matched csc settings"

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 402
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->init()V

    .line 403
    return-void

    .line 407
    :cond_3
    const-string v4, "EnableIMS"

    .line 408
    .local v4, "enableIms":Ljava/lang/String;
    const-string v6, "EnableVoLTE"

    .line 409
    .local v6, "enableVolte":Ljava/lang/String;
    const-string v10, "EnableVoiceoverWIFI"

    .line 410
    .local v10, "enableVowifi":Ljava/lang/String;
    const-string v15, "EnableSMSoverIP"

    .line 411
    .local v15, "enableSmsip":Ljava/lang/String;
    move/from16 v17, v2

    .end local v2    # "hasSIM":Z
    .local v17, "hasSIM":Z
    const-string v2, "EnableRCS"

    .line 412
    .local v2, "enableRcs":Ljava/lang/String;
    move-object/from16 v18, v3

    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v18, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v3, "EnableRCSchat"

    .line 413
    .local v3, "enableRcsChat":Ljava/lang/String;
    move/from16 v19, v8

    .end local v8    # "isLabSimCard":Z
    .local v19, "isLabSimCard":Z
    const-string v8, "EnableRCSchatbot"

    .line 415
    .local v8, "enableRcsChatbot":Ljava/lang/String;
    move-object/from16 v20, v9

    move-object/from16 v21, v13

    const/4 v9, 0x0

    .end local v9    # "cscImsSettings":Ljava/lang/Integer;
    .end local v13    # "mnoname":Ljava/lang/String;
    .local v20, "cscImsSettings":Ljava/lang/Integer;
    .local v21, "mnoname":Ljava/lang/String;
    invoke-static {v1, v4, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v13

    .line 416
    .local v13, "isEnableIms":Z
    invoke-static {v1, v2, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v22

    .line 417
    .local v22, "isEnableRcs":Z
    if-eqz v13, :cond_4

    if-eqz v22, :cond_4

    .line 418
    invoke-static {v1, v3, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v23

    if-eqz v23, :cond_4

    const/4 v9, 0x1

    goto :goto_1

    :cond_4
    const/4 v9, 0x0

    .line 419
    .local v9, "isEnableRcsChat":Z
    :goto_1
    if-eqz v13, :cond_6

    move-object/from16 v23, v2

    const/4 v2, 0x0

    .end local v2    # "enableRcs":Ljava/lang/String;
    .local v23, "enableRcs":Ljava/lang/String;
    invoke-static {v1, v6, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v16

    if-nez v16, :cond_5

    .line 420
    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v16

    if-nez v16, :cond_5

    .line 421
    invoke-static {v1, v15, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v24

    if-eqz v24, :cond_7

    :cond_5
    const/4 v2, 0x1

    goto :goto_2

    .line 419
    .end local v23    # "enableRcs":Ljava/lang/String;
    .restart local v2    # "enableRcs":Ljava/lang/String;
    :cond_6
    move-object/from16 v23, v2

    .line 421
    .end local v2    # "enableRcs":Ljava/lang/String;
    .restart local v23    # "enableRcs":Ljava/lang/String;
    :cond_7
    const/4 v2, 0x0

    .line 422
    .local v2, "isEnableVolte":Z
    :goto_2
    if-eqz v13, :cond_8

    if-eqz v22, :cond_8

    .line 423
    move-object/from16 v24, v3

    const/4 v3, 0x0

    .end local v3    # "enableRcsChat":Ljava/lang/String;
    .local v24, "enableRcsChat":Ljava/lang/String;
    invoke-static {v1, v8, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v25

    if-eqz v25, :cond_9

    const/4 v3, 0x1

    goto :goto_3

    .line 422
    .end local v24    # "enableRcsChat":Ljava/lang/String;
    .restart local v3    # "enableRcsChat":Ljava/lang/String;
    :cond_8
    move-object/from16 v24, v3

    .line 423
    .end local v3    # "enableRcsChat":Ljava/lang/String;
    .restart local v24    # "enableRcsChat":Ljava/lang/String;
    :cond_9
    const/4 v3, 0x0

    .line 426
    .local v3, "isEnableRcsChatbot":Z
    :goto_3
    new-instance v25, Ljava/util/HashMap;

    invoke-direct/range {v25 .. v25}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v26, v25

    .line 427
    .local v26, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    move/from16 v25, v3

    .end local v3    # "isEnableRcsChatbot":Z
    .local v25, "isEnableRcsChatbot":Z
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v3

    move-object/from16 v27, v4

    .end local v4    # "enableIms":Ljava/lang/String;
    .local v27, "enableIms":Ljava/lang/String;
    array-length v4, v3

    move-object/from16 v28, v6

    const/4 v6, 0x0

    .end local v6    # "enableVolte":Ljava/lang/String;
    .local v28, "enableVolte":Ljava/lang/String;
    :goto_4
    if-ge v6, v4, :cond_a

    move/from16 v29, v4

    aget-object v4, v3, v6

    .line 428
    .local v4, "serviceSwitch":Ljava/lang/String;
    move-object/from16 v30, v3

    move-object/from16 v3, v26

    .end local v26    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .local v3, "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {v3, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    .end local v4    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v29

    move-object/from16 v3, v30

    goto :goto_4

    .line 430
    .end local v3    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .restart local v26    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    :cond_a
    move-object/from16 v3, v26

    .end local v26    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    .restart local v3    # "serviceMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    move-object/from16 v26, v8

    const/4 v8, 0x0

    .end local v8    # "enableRcsChatbot":Ljava/lang/String;
    .local v26, "enableRcsChatbot":Ljava/lang/String;
    :goto_5
    if-ge v8, v6, :cond_b

    move/from16 v29, v6

    aget-object v6, v4, v8

    .line 431
    .local v6, "serviceSwitch":Ljava/lang/String;
    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    .end local v6    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    move/from16 v6, v29

    goto :goto_5

    .line 433
    :cond_b
    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string/jumbo v8, "updateServiceSwitch: Turning all the switches off."

    invoke-virtual {v4, v6, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 439
    if-eqz v13, :cond_14

    .line 442
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->getCscImsSettingServiceSwitchTable()Ljava/util/HashMap;

    move-result-object v4

    .line 443
    .local v4, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    .line 445
    .local v6, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    move-object/from16 v30, v6

    .end local v6    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v30, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v6, v29

    check-cast v6, Ljava/lang/String;

    .line 447
    .local v6, "cscField":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v29

    move-object/from16 v31, v4

    .end local v4    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v31, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v4, v29

    check-cast v4, Ljava/lang/String;

    .line 448
    .local v4, "serviceSwitch":Ljava/lang/String;
    move-object/from16 v29, v8

    invoke-virtual {v1, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 449
    .local v8, "switchValue":Ljava/lang/String;
    move-object/from16 v32, v10

    .end local v10    # "enableVowifi":Ljava/lang/String;
    .local v32, "enableVowifi":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    move-object/from16 v33, v14

    .end local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v33, "mno":Lcom/sec/internal/ims/util/Mno;
    iget v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    move-object/from16 v34, v15

    .end local v15    # "enableSmsip":Ljava/lang/String;
    .local v34, "enableSmsip":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v35, v12

    const-string v12, "CSC field: "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "["

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] -> Switching "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v14, v12}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 451
    const-string v10, "TRUE"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 452
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    const v10, 0x10030020

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget v14, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ",ON:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 455
    .end local v4    # "serviceSwitch":Ljava/lang/String;
    .end local v6    # "cscField":Ljava/lang/String;
    .end local v8    # "switchValue":Ljava/lang/String;
    :cond_c
    move-object/from16 v8, v29

    move-object/from16 v6, v30

    move-object/from16 v4, v31

    move-object/from16 v10, v32

    move-object/from16 v14, v33

    move-object/from16 v15, v34

    move-object/from16 v12, v35

    goto/16 :goto_6

    .line 458
    .end local v30    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v31    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v32    # "enableVowifi":Ljava/lang/String;
    .end local v33    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v34    # "enableSmsip":Ljava/lang/String;
    .local v4, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .local v6, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v10    # "enableVowifi":Ljava/lang/String;
    .restart local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v15    # "enableSmsip":Ljava/lang/String;
    :cond_d
    move-object/from16 v31, v4

    move-object/from16 v30, v6

    move-object/from16 v32, v10

    move-object/from16 v35, v12

    move-object/from16 v33, v14

    move-object/from16 v34, v15

    .end local v4    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v10    # "enableVowifi":Ljava/lang/String;
    .end local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v15    # "enableSmsip":Ljava/lang/String;
    .restart local v30    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v31    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v32    # "enableVowifi":Ljava/lang/String;
    .restart local v33    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v34    # "enableSmsip":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v4

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string v8, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v4, v6, v8}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 459
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    .line 460
    const-string v6, "Jansky"

    invoke-virtual {v6}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    .line 459
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 461
    const-string v4, "cdpn"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    :cond_e
    if-eqz v2, :cond_f

    .line 466
    const-string/jumbo v4, "ss"

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    :cond_f
    if-eqz v22, :cond_15

    .line 472
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v6, :cond_10

    aget-object v10, v4, v8

    .line 473
    .local v10, "serviceSwitch":Ljava/lang/String;
    invoke-interface {v3, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    .end local v10    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 475
    :cond_10
    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string/jumbo v6, "updateServiceSwitch: Turning on all the RCS services."

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 478
    if-nez v9, :cond_12

    .line 479
    iget-object v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string/jumbo v6, "updateServiceSwitch: Turning off RCS Chat Service"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 481
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v5, :cond_11

    aget-object v8, v4, v6

    .line 482
    .local v8, "serviceSwitch":Ljava/lang/String;
    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    .end local v8    # "serviceSwitch":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 484
    :cond_11
    const v4, 0x10030021

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",OFF CHAT SW"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 497
    :cond_12
    iget v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    iget-object v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    const-string v6, "imsswitch"

    const/4 v7, 0x0

    invoke-static {v4, v5, v6, v7, v7}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 499
    .local v4, "sp":Landroid/content/SharedPreferences;
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_15

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    .line 500
    invoke-virtual {v1, v11}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    if-eq v5, v6, :cond_13

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    .line 501
    invoke-virtual {v1, v11}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    if-ne v5, v6, :cond_15

    .line 502
    :cond_13
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v22

    move/from16 v4, v22

    goto :goto_9

    .line 439
    .end local v4    # "sp":Landroid/content/SharedPreferences;
    .end local v30    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v31    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v32    # "enableVowifi":Ljava/lang/String;
    .end local v33    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v34    # "enableSmsip":Ljava/lang/String;
    .local v10, "enableVowifi":Ljava/lang/String;
    .restart local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v15    # "enableSmsip":Ljava/lang/String;
    :cond_14
    move-object/from16 v32, v10

    move-object/from16 v35, v12

    move-object/from16 v33, v14

    move-object/from16 v34, v15

    .line 507
    .end local v10    # "enableVowifi":Ljava/lang/String;
    .end local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v15    # "enableSmsip":Ljava/lang/String;
    .restart local v32    # "enableVowifi":Ljava/lang/String;
    .restart local v33    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v34    # "enableSmsip":Ljava/lang/String;
    :cond_15
    move/from16 v4, v22

    .end local v22    # "isEnableRcs":Z
    .local v4, "isEnableRcs":Z
    :goto_9
    iget-object v5, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v6, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "updateServiceSwitch: ims ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "] volte ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "] rcs ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-object/from16 v8, v35

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 511
    iput-boolean v2, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mVoLteEnabled:Z

    .line 512
    iput-boolean v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mRcsEnabled:Z

    .line 513
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->enable(Ljava/util/Map;)V

    .line 514
    return-void

    .line 383
    .end local v4    # "isEnableRcs":Z
    .end local v13    # "isEnableIms":Z
    .end local v17    # "hasSIM":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v19    # "isLabSimCard":Z
    .end local v20    # "cscImsSettings":Ljava/lang/Integer;
    .end local v21    # "mnoname":Ljava/lang/String;
    .end local v23    # "enableRcs":Ljava/lang/String;
    .end local v24    # "enableRcsChat":Ljava/lang/String;
    .end local v25    # "isEnableRcsChatbot":Z
    .end local v26    # "enableRcsChatbot":Ljava/lang/String;
    .end local v27    # "enableIms":Ljava/lang/String;
    .end local v28    # "enableVolte":Ljava/lang/String;
    .end local v32    # "enableVowifi":Ljava/lang/String;
    .end local v33    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v34    # "enableSmsip":Ljava/lang/String;
    .local v2, "hasSIM":Z
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v8, "isLabSimCard":Z
    .local v9, "cscImsSettings":Ljava/lang/Integer;
    :cond_16
    move/from16 v17, v2

    move-object/from16 v18, v3

    move/from16 v19, v8

    move-object/from16 v20, v9

    .line 387
    .end local v2    # "hasSIM":Z
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v8    # "isLabSimCard":Z
    .end local v9    # "cscImsSettings":Ljava/lang/Integer;
    .restart local v17    # "hasSIM":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v19    # "isLabSimCard":Z
    .restart local v20    # "cscImsSettings":Ljava/lang/Integer;
    :goto_a
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.IMS_SETTINGS_UPDATED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 388
    .local v2, "intent":Landroid/content/Intent;
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 389
    iget-object v3, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->LOG_TAG:Ljava/lang/String;

    iget v4, v0, Lcom/sec/internal/ims/settings/ImsServiceSwitchBase;->mPhoneId:I

    const-string v5, "No operator code for settings. Update UI!"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 390
    return-void
.end method
