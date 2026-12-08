.class public Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;
.super Ljava/lang/Object;
.source "SettingsProviderUtility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;
    }
.end annotation


# static fields
.field private static mOldBackupFileList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;->mOldBackupFileList:Ljava/util/ArrayList;

    .line 19
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;->mOldBackupFileList:Ljava/util/ArrayList;

    const-string v1, "/efs/ims_setting/ims_setting_bak.dat"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 20
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;->mOldBackupFileList:Ljava/util/ArrayList;

    const-string v1, "/efs/ims_setting/ims_setting.dat"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDbCreatState(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .line 24
    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, "imsconfig"

    invoke-static {v1, p0, v2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 26
    .local v1, "prefs":Landroid/content/SharedPreferences;
    if-eqz v1, :cond_2

    const-string/jumbo v2, "setting_db_created"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 29
    :cond_0
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 30
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATING_FAIL:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    .line 29
    :goto_0
    return-object v0

    .line 27
    :cond_2
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_NEVER_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    return-object v0
.end method

.method public static setDbCreated(Landroid/content/Context;Z)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "isCreated"    # Z

    .line 34
    const/4 v0, -0x1

    const-string v1, "imsconfig"

    const-string/jumbo v2, "setting_db_created"

    invoke-static {v0, p0, v1, v2, p1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 36
    return-void
.end method
