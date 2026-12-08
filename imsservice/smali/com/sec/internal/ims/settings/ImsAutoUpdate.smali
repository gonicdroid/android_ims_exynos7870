.class public Lcom/sec/internal/ims/settings/ImsAutoUpdate;
.super Ljava/lang/Object;
.source "ImsAutoUpdate.java"


# static fields
.field private static final GLOBALSETTINGS_UPDATE:Ljava/lang/String; = "globalsettings_update"

.field public static final IMSPROFILE_UPDATE:Ljava/lang/String; = "imsprofile_update"

.field private static final IMSUPDATE_JSON_FILE:Ljava/lang/String; = "imsupdate.json"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MNOMAPUPDATE_JSON_FILE:Ljava/lang/String; = "mnomapupdate.json"

.field private static final MNOMAP_UPDATE:Ljava/lang/String; = "mnomap_update"

.field private static final RCSRPOLICY_UPDATE:Ljava/lang/String; = "rcspolicy_update"

.field public static final RESOURCE_DOWNLOAD:I = 0x0

.field public static final RESOURCE_IMSUPDATE:I = 0x1

.field public static final RESOURCE_MNOMAPUPDATE:I = 0x2

.field public static final RESOURCE_MOBILITY_GLOBAL:I = 0x3

.field public static final TAG_DEFAULT_RCS_POLICY:Ljava/lang/String; = "default_rcs_policy"

.field public static final TAG_DEFAULT_UP_POLICY:Ljava/lang/String; = "default_up_policy"

.field public static final TAG_GC_BLOCK_MCC_LIST:Ljava/lang/String; = "gc_block_mcc_list"

.field public static final TAG_GLOBALSETTINGS:Ljava/lang/String; = "globalsetting"

.field public static final TAG_GLOBALSETTINGS_DEFAULT:Ljava/lang/String; = "defaultsetting"

.field public static final TAG_GLOBALSETTINGS_NOHIT:Ljava/lang/String; = "nohitsetting"

.field public static final TAG_MNOMAP_ADD:Ljava/lang/String; = "add_mnomap"

.field public static final TAG_MNOMAP_REMOVE:Ljava/lang/String; = "remove_mnomap"

.field public static final TAG_POLICY_NAME:Ljava/lang/String; = "policy_name"

.field private static final TAG_PROFILE:Ljava/lang/String; = "profile"

.field public static final TAG_RCS_POLICY:Ljava/lang/String; = "rcs_policy"

.field public static final TAG_REPLACE_GC_BLOCK_MCC_LIST:Ljava/lang/String; = "replace_gc_block_mcc_list"

.field private static final UPDATE_FILE_PATH_CSC:Ljava/lang/String; = "/system/csc"

.field private static volatile mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCurrentHash:Ljava/lang/String;

.field private mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

.field private mHashChanged:Z

.field private mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

.field private mImsMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

.field private mLoaded:Z

.field public mMnomapUpdate:Lcom/google/gson/JsonElement;

.field private mNote:Ljava/lang/String;

.field private mUpdate:Lcom/google/gson/JsonElement;

.field private mUpdatedGlobalSettings:Z

.field private mUpdatedImsProfile:Z


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 145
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

.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    .line 88
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mLoaded:Z

    .line 67
    sget-object v1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    iput-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    .line 68
    sget-object v1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    iput-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    .line 69
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mCurrentHash:Ljava/lang/String;

    .line 70
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    .line 71
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedImsProfile:Z

    .line 72
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedGlobalSettings:Z

    .line 73
    iput-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    .line 80
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/HashManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/HashManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

    .line 81
    invoke-static {p1}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mImsMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/config/DynamicImsConfig;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    .line 83
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/DynamicImsConfig;->load()V

    .line 84
    iput-object p1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mContext:Landroid/content/Context;

    .line 85
    return-void
.end method

.method private applyRcsDefaultPolicyUpdate(Lcom/google/gson/JsonElement;IZ)Lcom/google/gson/JsonElement;
    .locals 8
    .param p1, "orgDefaultPolicy"    # Lcom/google/gson/JsonElement;
    .param p2, "source"    # I
    .param p3, "isUp"    # Z

    .line 561
    const-string/jumbo v0, "rcspolicy_update"

    const-string v1, " source "

    if-eqz p3, :cond_0

    const-string v2, "default_up_policy"

    goto :goto_0

    :cond_0
    const-string v2, "default_rcs_policy"

    .line 562
    .local v2, "defaultPolicyTag":Ljava/lang/String;
    :goto_0
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 563
    .local v3, "jsonSource":Lcom/google/gson/JsonElement;
    sget-object v4, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 565
    .local v4, "updateDefaultPolicy":Lcom/google/gson/JsonElement;
    :try_start_0
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 567
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    invoke-virtual {v5, v0}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 568
    .local v0, "update":Lcom/google/gson/JsonObject;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 570
    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v5

    .line 576
    .end local v0    # "update":Lcom/google/gson/JsonObject;
    :cond_1
    goto :goto_1

    .line 573
    :catch_0
    move-exception v0

    .line 574
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v5, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "exception on applyDefaultRcsPolicyUpdate :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->sourceToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 574
    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_1
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v0

    const-string v5, "applyDefaultRcsPolicyUpdate :"

    if-nez v0, :cond_2

    .line 579
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 580
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->sourceToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not valid"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 579
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    return-object p1

    .line 584
    :cond_2
    invoke-static {p1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 585
    .local v0, "merged":Lcom/google/gson/JsonElement;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 586
    return-object v0

    .line 589
    :cond_3
    sget-object v6, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 590
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->sourceToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " merge result not valid"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 589
    invoke-static {v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    return-object p1
.end method

.method private applyRcsPolicySettingUpdate(Lcom/google/gson/JsonElement;ILjava/lang/String;)Lcom/google/gson/JsonElement;
    .locals 10
    .param p1, "orgPolicy"    # Lcom/google/gson/JsonElement;
    .param p2, "source"    # I
    .param p3, "orgPolicyName"    # Ljava/lang/String;

    .line 616
    const-string/jumbo v0, "policy_name"

    const-string/jumbo v1, "rcs_policy"

    const-string/jumbo v2, "rcspolicy_update"

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 617
    .local v3, "jsonSource":Lcom/google/gson/JsonElement;
    sget-object v4, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 619
    .local v4, "updatePolicy":Lcom/google/gson/JsonElement;
    :try_start_0
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 621
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 622
    .local v2, "updateListobj":Lcom/google/gson/JsonObject;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v2, v1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 624
    invoke-virtual {v2, v1}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v1

    .line 625
    .local v1, "updateList":Lcom/google/gson/JsonArray;
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/gson/JsonElement;

    .line 626
    .local v6, "elm":Lcom/google/gson/JsonElement;
    invoke-virtual {v6}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v7

    .line 627
    .local v7, "obj":Lcom/google/gson/JsonObject;
    invoke-virtual {v7, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 629
    invoke-virtual {v7, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    .line 631
    .local v8, "policyName":Ljava/lang/String;
    invoke-static {v8, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v9, :cond_0

    .line 633
    move-object v4, v6

    .line 634
    goto :goto_1

    .line 637
    .end local v6    # "elm":Lcom/google/gson/JsonElement;
    .end local v7    # "obj":Lcom/google/gson/JsonObject;
    .end local v8    # "policyName":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 643
    .end local v1    # "updateList":Lcom/google/gson/JsonArray;
    .end local v2    # "updateListobj":Lcom/google/gson/JsonObject;
    :cond_1
    :goto_1
    nop

    .line 645
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v0

    const-string v1, " source "

    const-string v2, "applyRcsPolicySettingUpdate : "

    if-nez v0, :cond_2

    .line 646
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->sourceToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " not valid"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 646
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    return-object p1

    .line 652
    :cond_2
    invoke-static {p1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 653
    .local v0, "merged":Lcom/google/gson/JsonElement;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 654
    return-object v0

    .line 657
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->sourceToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " merge result not valid"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 657
    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    return-object p1

    .line 640
    .end local v0    # "merged":Lcom/google/gson/JsonElement;
    :catch_0
    move-exception v0

    .line 641
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "exception on applyRcsPolicySettingUpdate : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    return-object p1
.end method

.method private static getIndexWithMnoname(Lcom/google/gson/JsonArray;Ljava/lang/String;)I
    .locals 4
    .param p0, "array"    # Lcom/google/gson/JsonArray;
    .param p1, "mnoname"    # Ljava/lang/String;

    .line 663
    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->isJsonNull()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 664
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 666
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 667
    .local v1, "obj":Lcom/google/gson/JsonObject;
    const-string v2, "mnoname"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 668
    .local v2, "mnonameVal":Lcom/google/gson/JsonElement;
    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->isJsonNull()Z

    move-result v3

    if-nez v3, :cond_0

    .line 669
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_0

    .line 670
    return v0

    .line 674
    .end local v1    # "obj":Lcom/google/gson/JsonObject;
    .end local v2    # "mnonameVal":Lcom/google/gson/JsonElement;
    :cond_0
    goto :goto_1

    .line 672
    :catch_0
    move-exception v1

    .line 673
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 664
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 678
    .end local v0    # "i":I
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no matched element with mnoname "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    const/4 v0, -0x1

    return v0
.end method

.method private static getIndexWithNames(Lcom/google/gson/JsonArray;Ljava/lang/String;Ljava/lang/String;)I
    .locals 5
    .param p0, "array"    # Lcom/google/gson/JsonArray;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "mnoname"    # Ljava/lang/String;

    .line 684
    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->isJsonNull()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 685
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 687
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 688
    .local v1, "obj":Lcom/google/gson/JsonObject;
    const-string v2, "name"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 689
    .local v2, "nameVal":Lcom/google/gson/JsonElement;
    const-string v3, "mnoname"

    invoke-virtual {v1, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    .line 690
    .local v3, "mnonameVal":Lcom/google/gson/JsonElement;
    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->isJsonNull()Z

    move-result v4

    if-nez v4, :cond_0

    .line 691
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 692
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_0

    .line 693
    return v0

    .line 697
    .end local v1    # "obj":Lcom/google/gson/JsonObject;
    .end local v2    # "nameVal":Lcom/google/gson/JsonElement;
    .end local v3    # "mnonameVal":Lcom/google/gson/JsonElement;
    :cond_0
    goto :goto_1

    .line 695
    :catch_0
    move-exception v1

    .line 696
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 685
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 701
    .end local v0    # "i":I
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no matched element with name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "and mnoname "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    const/4 v0, -0x1

    return v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .line 91
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-nez v0, :cond_1

    .line 92
    const-class v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    .line 95
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->copyMnoMapUpdateToInternal()V

    .line 96
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->checkLoaded()Z

    .line 98
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 101
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mInstance:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    return-object v0
.end method

.method private getUpdateFilePath()Ljava/lang/String;
    .locals 7

    .line 224
    const-string v0, ""

    .line 225
    .local v0, "path":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isOmcModel()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 226
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getNWPath()Ljava/lang/String;

    move-result-object v1

    .line 227
    .local v1, "omcPath":Ljava/lang/String;
    const-string v2, "/system/csc"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 228
    const-string v0, "/system/csc/imsupdate.json"

    goto :goto_0

    .line 230
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getNWPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "imsupdate.json"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 232
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 233
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_1

    .line 234
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getEtcPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 237
    .end local v1    # "omcPath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    :cond_1
    :goto_0
    goto :goto_1

    .line 238
    :cond_2
    const-string v0, "/system/csc/imsupdate.json"

    .line 240
    :goto_1
    return-object v0
.end method

.method private loadImsAutoUpdate()Z
    .locals 14

    .line 114
    const/4 v0, 0x0

    .line 116
    .local v0, "result":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getUpdateFilePath()Ljava/lang/String;

    move-result-object v1

    .line 117
    .local v1, "updateFilePath":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Use imsupdate file on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 120
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-string v4, "]"

    const-string v5, "imsupdate"

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_2

    .line 121
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    .local v3, "fis":Ljava/io/FileInputStream;
    :try_start_1
    new-instance v6, Lcom/google/gson/stream/JsonReader;

    new-instance v7, Ljava/io/BufferedReader;

    new-instance v10, Ljava/io/InputStreamReader;

    invoke-direct {v10, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v6, v7}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 121
    .local v6, "reader":Lcom/google/gson/stream/JsonReader;
    nop

    .line 124
    :try_start_2
    new-instance v7, Lcom/google/gson/JsonParser;

    invoke-direct {v7}, Lcom/google/gson/JsonParser;-><init>()V

    .line 125
    .local v7, "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v7, v6}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v10

    iput-object v10, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    .line 126
    iget-object v10, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v10

    if-nez v10, :cond_0

    iget-object v10, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 127
    const/4 v0, 0x1

    .line 128
    iget-object v10, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v10

    const-string v11, "note"

    invoke-virtual {v10, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v10

    .line 129
    .local v10, "note":Lcom/google/gson/JsonElement;
    if-eqz v10, :cond_0

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v11

    if-nez v11, :cond_0

    .line 130
    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    .line 131
    sget-object v11, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "imsupdate is ready : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .end local v10    # "note":Lcom/google/gson/JsonElement;
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v10

    long-to-int v10, v10

    new-array v10, v10, [B

    .line 137
    .local v10, "content":[B
    invoke-virtual {v3}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 138
    invoke-virtual {v3, v10}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    .line 139
    .local v8, "cnt":I
    if-gtz v8, :cond_1

    .line 140
    sget-object v9, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Failed to read imsupdate.json! Got ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_1
    iget-object v9, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

    invoke-virtual {v9, v5, v10}, Lcom/sec/internal/ims/imsservice/HashManager;->getHash(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mCurrentHash:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 145
    .end local v7    # "parser":Lcom/google/gson/JsonParser;
    .end local v8    # "cnt":I
    .end local v10    # "content":[B
    const/4 v7, 0x0

    :try_start_3
    invoke-static {v7, v6}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    :try_start_4
    invoke-static {v7, v3}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_0

    .line 121
    .restart local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    :catchall_0
    move-exception v7

    .end local v0    # "result":Z
    .end local v1    # "updateFilePath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :try_start_5
    throw v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 145
    .restart local v0    # "result":Z
    .restart local v1    # "updateFilePath":Ljava/lang/String;
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catchall_1
    move-exception v8

    :try_start_6
    invoke-static {v7, v6}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "result":Z
    .end local v1    # "updateFilePath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    throw v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 121
    .end local v6    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v0    # "result":Z
    .restart local v1    # "updateFilePath":Ljava/lang/String;
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catchall_2
    move-exception v6

    .end local v0    # "result":Z
    .end local v1    # "updateFilePath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :try_start_7
    throw v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 145
    .restart local v0    # "result":Z
    .restart local v1    # "updateFilePath":Ljava/lang/String;
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catchall_3
    move-exception v7

    :try_start_8
    invoke-static {v6, v3}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "result":Z
    .end local v1    # "updateFilePath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    throw v7
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_8 .. :try_end_8} :catch_0

    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v0    # "result":Z
    .restart local v1    # "updateFilePath":Ljava/lang/String;
    .restart local v2    # "file":Ljava/io/File;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catch_0
    move-exception v3

    .line 146
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 147
    sget-object v6, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v7, "imsupdate.json parsing fail."

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    const/4 v0, 0x0

    .line 149
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 151
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v6, "imsupdate.json not found."

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    const-string v3, ""

    iput-object v3, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mCurrentHash:Ljava/lang/String;

    .line 153
    const/4 v0, 0x0

    .line 156
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

    iget-object v6, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mCurrentHash:Ljava/lang/String;

    invoke-virtual {v3, v5, v6}, Lcom/sec/internal/ims/imsservice/HashManager;->isHashChanged(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    .line 157
    sget-object v3, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loadImsAutoUpdate: hash changed ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    return v0
.end method

.method private sourceToString(I)Ljava/lang/String;
    .locals 2
    .param p1, "source"    # I

    .line 282
    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN update source "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 288
    :cond_0
    const-string v0, "MOBILITY_GLOBAL"

    return-object v0

    .line 286
    :cond_1
    const-string v0, "MNOUPDATE"

    return-object v0

    .line 284
    :cond_2
    const-string v0, "IMSUPDATE"

    return-object v0

    .line 290
    :cond_3
    const-string v0, "SMK"

    return-object v0
.end method


# virtual methods
.method public applyDefaultSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;
    .locals 4
    .param p1, "defaultElement"    # Lcom/google/gson/JsonElement;

    .line 502
    const-string v0, "defaultsetting"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 503
    .local v1, "smkUpdatedDefault":Lcom/google/gson/JsonElement;
    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 505
    .local v0, "autoUpdatedDefaultt":Lcom/google/gson/JsonElement;
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isForceSMKUpdate()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 506
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SMK ForceMode - default"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 508
    invoke-static {p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 509
    .local v2, "mergedDefault":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 510
    move-object p1, v2

    .line 514
    .end local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 515
    invoke-static {p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 516
    .restart local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 517
    move-object p1, v2

    goto :goto_0

    .line 522
    .end local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    :cond_1
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 523
    invoke-static {p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 524
    .restart local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 525
    move-object p1, v2

    .line 530
    .end local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 531
    invoke-static {p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 532
    .restart local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 533
    move-object p1, v2

    .line 538
    .end local v2    # "mergedDefault":Lcom/google/gson/JsonElement;
    :cond_3
    :goto_0
    return-object p1
.end method

.method public applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;
    .locals 7
    .param p1, "globalElement"    # Lcom/google/gson/JsonElement;
    .param p2, "source"    # I

    .line 430
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 431
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Not a valid GlobalElement."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    return-object p1

    .line 435
    :cond_0
    move-object v0, p1

    .line 436
    .local v0, "updatedProf":Lcom/google/gson/JsonElement;
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    const-string v2, "mnoname"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    .line 437
    .local v1, "orgMnoName":Ljava/lang/String;
    const-string v2, "globalsetting"

    invoke-virtual {p0, p2, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 439
    .local v2, "updateDiff":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 440
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getIndexWithMnoname(Lcom/google/gson/JsonArray;Ljava/lang/String;)I

    move-result v3

    .line 441
    .local v3, "index":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 442
    sget-object v4, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Found Globalsetting for : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v4

    .line 444
    .local v4, "updateElement":Lcom/google/gson/JsonElement;
    invoke-static {p1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 448
    .end local v3    # "index":I
    .end local v4    # "updateElement":Lcom/google/gson/JsonElement;
    :cond_1
    sget-object v3, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    if-eq v0, v3, :cond_2

    move-object v3, v0

    goto :goto_0

    :cond_2
    move-object v3, p1

    :goto_0
    return-object v3
.end method

.method public applyImsProfileUpdate(Lcom/google/gson/JsonArray;)Lcom/google/gson/JsonElement;
    .locals 4
    .param p1, "baseProfiles"    # Lcom/google/gson/JsonArray;

    .line 349
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isForceSMKUpdate()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 350
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SMK ForceMode - ImsProfile"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    invoke-virtual {p0, p1, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyImsProfileUpdate(Lcom/google/gson/JsonArray;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 356
    .local v0, "profiles":Lcom/google/gson/JsonElement;
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v3

    invoke-virtual {p0, v3, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyImsProfileUpdate(Lcom/google/gson/JsonArray;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    goto :goto_0

    .line 359
    .end local v0    # "profiles":Lcom/google/gson/JsonElement;
    :cond_0
    invoke-virtual {p0, p1, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyImsProfileUpdate(Lcom/google/gson/JsonArray;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 362
    .restart local v0    # "profiles":Lcom/google/gson/JsonElement;
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v1

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyImsProfileUpdate(Lcom/google/gson/JsonArray;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 365
    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedImsProfile:Z

    .line 366
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedGlobalSettings:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    if-eqz v1, :cond_1

    .line 367
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->saveHash()V

    .line 370
    :cond_1
    return-object v0
.end method

.method public applyImsProfileUpdate(Lcom/google/gson/JsonArray;I)Lcom/google/gson/JsonElement;
    .locals 13
    .param p1, "baseProfiles"    # Lcom/google/gson/JsonArray;
    .param p2, "source"    # I

    .line 374
    const-class v0, Lcom/google/gson/JsonArray;

    invoke-static {p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->deepCopy(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonArray;

    .line 375
    .local v0, "orgProfiles":Lcom/google/gson/JsonArray;
    const-string/jumbo v1, "profile"

    invoke-virtual {p0, p2, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getImsProfileUpdate(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 377
    .local v1, "update":Lcom/google/gson/JsonElement;
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->isJsonNull()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 378
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/gson/JsonElement;

    .line 379
    .local v3, "p":Lcom/google/gson/JsonElement;
    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v4

    .line 380
    .local v4, "prof":Lcom/google/gson/JsonObject;
    const-string v5, "name"

    invoke-virtual {v4, v5}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "mnoname"

    invoke-virtual {v4, v6}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 381
    invoke-virtual {v4, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v5

    .line 382
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {v4, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    .line 383
    .local v7, "mnoname":Ljava/lang/String;
    invoke-static {v0, v5, v7}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getIndexWithNames(Lcom/google/gson/JsonArray;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 384
    .local v8, "index":I
    const/4 v9, -0x1

    if-ne v8, v9, :cond_0

    .line 385
    invoke-virtual {v0, v3}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 386
    sget-object v6, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "add imsprofile for "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 389
    :cond_0
    invoke-virtual {v4, v6}, Lcom/google/gson/JsonObject;->remove(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v9

    .line 390
    .local v9, "tmp":Lcom/google/gson/JsonElement;
    invoke-virtual {v0, v8}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v10

    .line 391
    .local v10, "profUpdate":Lcom/google/gson/JsonElement;
    invoke-static {v10, v3}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v11

    .line 392
    .local v11, "updatedProf":Lcom/google/gson/JsonElement;
    invoke-virtual {v11}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v12

    if-nez v12, :cond_1

    .line 393
    invoke-virtual {v0, v8, v11}, Lcom/google/gson/JsonArray;->set(ILcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    .line 396
    :cond_1
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v12

    if-nez v12, :cond_2

    .line 397
    invoke-virtual {v4, v6, v9}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    .line 401
    .end local v3    # "p":Lcom/google/gson/JsonElement;
    .end local v4    # "prof":Lcom/google/gson/JsonObject;
    .end local v5    # "name":Ljava/lang/String;
    .end local v7    # "mnoname":Ljava/lang/String;
    .end local v8    # "index":I
    .end local v9    # "tmp":Lcom/google/gson/JsonElement;
    .end local v10    # "profUpdate":Lcom/google/gson/JsonElement;
    .end local v11    # "updatedProf":Lcom/google/gson/JsonElement;
    :cond_2
    :goto_1
    goto :goto_0

    .line 404
    :cond_3
    return-object v0
.end method

.method public applyNohitSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;
    .locals 4
    .param p1, "nohitElement"    # Lcom/google/gson/JsonElement;

    .line 457
    const-string v0, "nohitsetting"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 458
    .local v1, "smkUpdatedNohit":Lcom/google/gson/JsonElement;
    const/4 v2, 0x1

    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 460
    .local v0, "autoUpdatedNohit":Lcom/google/gson/JsonElement;
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isForceSMKUpdate()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 461
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SMK ForceMode - Nohit"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 463
    invoke-static {p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 464
    .local v2, "mergedNohit":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 465
    move-object p1, v2

    .line 468
    .end local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 469
    invoke-static {p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 470
    .restart local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 471
    move-object p1, v2

    goto :goto_0

    .line 476
    .end local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    :cond_1
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 477
    invoke-static {p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 478
    .restart local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 479
    move-object p1, v2

    .line 484
    .end local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 485
    invoke-static {p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v2

    .line 486
    .restart local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 487
    move-object p1, v2

    .line 492
    .end local v2    # "mergedNohit":Lcom/google/gson/JsonElement;
    :cond_3
    :goto_0
    return-object p1
.end method

.method public checkLoaded()Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mLoaded:Z

    if-nez v0, :cond_3

    .line 106
    invoke-direct {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->loadImsAutoUpdate()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mLoaded:Z

    .line 109
    :cond_3
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mLoaded:Z

    return v0
.end method

.method public clearDownloadConfig()V
    .locals 1

    .line 714
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/DynamicImsConfig;->clearDownloadConfig()V

    .line 715
    return-void
.end method

.method public copyMnoMapUpdateToInternal()V
    .locals 4

    .line 174
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnoMapUpdateFile(Z)Ljava/io/File;

    move-result-object v0

    .line 175
    .local v0, "fromCsc":Ljava/io/File;
    if-nez v0, :cond_0

    .line 177
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v2, "There are no mnomapupdate.json on CSC"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void

    .line 180
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnoMapUpdateFile(Z)Ljava/io/File;

    move-result-object v1

    .line 181
    .local v1, "fromIntennal":Ljava/io/File;
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 182
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mnomapupdate.json copied to internal storage"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    return-void
.end method

.method public getDownloadConfig()Lcom/google/gson/JsonObject;
    .locals 1

    .line 718
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/DynamicImsConfig;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v0

    return-object v0
.end method

.method public getGlobalSettings(ILjava/lang/String;)Lcom/google/gson/JsonElement;
    .locals 5
    .param p1, "source"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 312
    const-string v0, "globalsettings_update"

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 314
    .local v1, "jsonSource":Lcom/google/gson/JsonElement;
    :try_start_0
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 315
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 318
    .local v0, "update":Lcom/google/gson/JsonObject;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 319
    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 324
    .end local v0    # "update":Lcom/google/gson/JsonObject;
    :cond_0
    goto :goto_0

    .line 322
    :catch_0
    move-exception v0

    .line 323
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to getGlobalSettings : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    return-object v0
.end method

.method public getImsProfileUpdate(ILjava/lang/String;)Lcom/google/gson/JsonElement;
    .locals 5
    .param p1, "source"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 297
    const-string v0, "imsprofile_update"

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 299
    .local v1, "jsonSource":Lcom/google/gson/JsonElement;
    :try_start_0
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 300
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 301
    .local v0, "update":Lcom/google/gson/JsonObject;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 302
    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 307
    .end local v0    # "update":Lcom/google/gson/JsonObject;
    :cond_0
    goto :goto_0

    .line 305
    :catch_0
    move-exception v0

    .line 306
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to getImsProfileUpdate : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    return-object v0
.end method

.method public getMnoMapUpdateFile(Z)Ljava/io/File;
    .locals 3
    .param p1, "internal"    # Z

    .line 163
    if-eqz p1, :cond_0

    .line 165
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mnomapupdate.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v0, "file":Ljava/io/File;
    goto :goto_0

    .line 167
    .end local v0    # "file":Ljava/io/File;
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnomapUpdateFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 169
    .restart local v0    # "file":Ljava/io/File;
    :goto_0
    return-object v0
.end method

.method public getMnomap(ILjava/lang/String;)Lcom/google/gson/JsonElement;
    .locals 5
    .param p1, "source"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 329
    const-string v0, "mnomap_update"

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->selectResource(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    .line 331
    .local v1, "jsonSource":Lcom/google/gson/JsonElement;
    :try_start_0
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 332
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 333
    .local v0, "update":Lcom/google/gson/JsonObject;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 334
    const-string v2, "[]"

    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 335
    sget-object v2, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    return-object v2

    .line 337
    :cond_0
    invoke-virtual {v0, p2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 342
    .end local v0    # "update":Lcom/google/gson/JsonObject;
    :cond_1
    goto :goto_0

    .line 340
    :catch_0
    move-exception v0

    .line 341
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to getMnomap : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    return-object v0
.end method

.method public getMnomapUpdateFilePath()Ljava/lang/String;
    .locals 7

    .line 244
    const-string v0, ""

    .line 245
    .local v0, "path":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isOmcModel()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 246
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getNWPath()Ljava/lang/String;

    move-result-object v1

    .line 247
    .local v1, "omcPath":Ljava/lang/String;
    const-string v2, "/system/csc"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 248
    const-string v0, "/system/csc/mnomapupdate.json"

    goto :goto_0

    .line 250
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getNWPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "mnomapupdate.json"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 253
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_1

    .line 254
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getEtcPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    .end local v1    # "omcPath":Ljava/lang/String;
    .end local v2    # "file":Ljava/io/File;
    :cond_1
    :goto_0
    goto :goto_1

    .line 258
    :cond_2
    const-string v0, "/system/csc/mnomapupdate.json"

    .line 260
    :goto_1
    return-object v0
.end method

.method public getRcsDefaultPolicyUpdate(Lcom/google/gson/JsonElement;Z)Lcom/google/gson/JsonElement;
    .locals 1
    .param p1, "defaultPolicy"    # Lcom/google/gson/JsonElement;
    .param p2, "isUp"    # Z

    .line 549
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyRcsDefaultPolicyUpdate(Lcom/google/gson/JsonElement;IZ)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 554
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyRcsDefaultPolicyUpdate(Lcom/google/gson/JsonElement;IZ)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 556
    return-object p1
.end method

.method public getRcsPolicyUpdate(Lcom/google/gson/JsonElement;Ljava/lang/String;)Lcom/google/gson/JsonElement;
    .locals 2
    .param p1, "policy"    # Lcom/google/gson/JsonElement;
    .param p2, "policyName"    # Ljava/lang/String;

    .line 595
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 603
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyRcsPolicySettingUpdate(Lcom/google/gson/JsonElement;ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 608
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyRcsPolicySettingUpdate(Lcom/google/gson/JsonElement;ILjava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    goto :goto_1

    .line 596
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "policyName is not valid or policy is JsonNull"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    :goto_1
    return-object p1
.end method

.method public getUpdatedGlobalSetting(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;
    .locals 6
    .param p1, "globalElement"    # Lcom/google/gson/JsonElement;

    .line 408
    const/4 v0, 0x0

    .line 410
    .local v0, "globalsetting":Lcom/google/gson/JsonElement;
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->isForceSMKUpdate()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    .line 411
    sget-object v1, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v5, "SMK ForceMode - GlobalSettings"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    invoke-virtual {p0, p1, v3}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 413
    invoke-virtual {p0, v0, v4}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 414
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    goto :goto_0

    .line 416
    :cond_0
    invoke-virtual {p0, p1, v3}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 417
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 418
    invoke-virtual {p0, v0, v4}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyGlobalSettingUpdate(Lcom/google/gson/JsonElement;I)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 421
    :goto_0
    iput-boolean v4, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedGlobalSettings:Z

    .line 422
    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdatedImsProfile:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    if-eqz v1, :cond_1

    .line 423
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->saveHash()V

    .line 426
    :cond_1
    return-object v0
.end method

.method public isForceSMKUpdate()Ljava/lang/Boolean;
    .locals 4

    .line 722
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 723
    .local v0, "result":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 724
    .local v1, "smkObject":Lcom/google/gson/JsonObject;
    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/DynamicImsConfig;->hasNewConfig()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 725
    :cond_0
    const-string/jumbo v2, "update_method"

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 726
    invoke-virtual {v1, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v2

    if-nez v2, :cond_1

    .line 727
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 730
    :cond_1
    return-object v0
.end method

.method public isUpdateNeeded()Z
    .locals 1

    .line 264
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->checkLoaded()Z

    .line 265
    iget-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/DynamicImsConfig;->hasNewConfig()Z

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

.method public loadMnomapAutoUpdate()Z
    .locals 9

    .line 187
    const/4 v0, 0x0

    .line 189
    .local v0, "result":Z
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getMnoMapUpdateFile(Z)Ljava/io/File;

    move-result-object v1

    .line 190
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 191
    :try_start_0
    new-instance v2, Lcom/google/gson/stream/JsonReader;

    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    new-instance v5, Ljava/io/FileInputStream;

    .line 192
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v2, v3}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    .local v2, "reader":Lcom/google/gson/stream/JsonReader;
    const/4 v3, 0x0

    .line 194
    :try_start_1
    new-instance v4, Lcom/google/gson/JsonParser;

    invoke-direct {v4}, Lcom/google/gson/JsonParser;-><init>()V

    .line 195
    .local v4, "parser":Lcom/google/gson/JsonParser;
    invoke-virtual {v4, v2}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v5

    iput-object v5, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    .line 196
    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v5

    if-nez v5, :cond_0

    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 197
    const/4 v0, 0x1

    .line 198
    iget-object v5, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v5

    const-string v6, "note"

    invoke-virtual {v5, v6}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    .line 199
    .local v5, "note":Lcom/google/gson/JsonElement;
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v6

    if-nez v6, :cond_0

    .line 200
    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    .line 201
    sget-object v6, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mnomapupdate is ready : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 204
    .end local v4    # "parser":Lcom/google/gson/JsonParser;
    .end local v5    # "note":Lcom/google/gson/JsonElement;
    :cond_0
    :try_start_2
    invoke-static {v3, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 191
    :catchall_0
    move-exception v3

    .end local v0    # "result":Z
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 204
    .restart local v0    # "result":Z
    .restart local v1    # "file":Ljava/io/File;
    .restart local v2    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catchall_1
    move-exception v4

    :try_start_4
    invoke-static {v3, v2}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "result":Z
    .end local v1    # "file":Ljava/io/File;
    .end local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    throw v4
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_4 .. :try_end_4} :catch_0

    .end local v2    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v0    # "result":Z
    .restart local v1    # "file":Ljava/io/File;
    .restart local p0    # "this":Lcom/sec/internal/ims/settings/ImsAutoUpdate;
    :catch_0
    move-exception v2

    .line 205
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 206
    sget-object v3, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mnomapupdate.json parsing fail."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    const/4 v0, 0x0

    .line 208
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    goto :goto_1

    .line 210
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mnomapupdate.json not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    const/4 v0, 0x0

    .line 214
    :goto_1
    return v0
.end method

.method public saveHash()V
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mCurrentHash:Ljava/lang/String;

    const-string v2, "imsupdate"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/HashManager;->saveHash(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashManager:Lcom/sec/internal/ims/imsservice/HashManager;

    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mNote:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/HashManager;->saveMemo(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mHashChanged:Z

    .line 221
    return-void
.end method

.method public selectResource(I)Lcom/google/gson/JsonElement;
    .locals 1
    .param p1, "source"    # I

    .line 269
    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    if-eqz v0, :cond_1

    .line 270
    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getDownloadConfig()Lcom/google/gson/JsonObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    :goto_0
    return-object v0

    .line 271
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mUpdate:Lcom/google/gson/JsonElement;

    return-object v0

    .line 273
    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mMnomapUpdate:Lcom/google/gson/JsonElement;

    return-object v0

    .line 275
    :cond_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mImsMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->getMobilityGlobalSettings()Lcom/google/gson/JsonElement;

    move-result-object v0

    return-object v0

    .line 278
    :cond_4
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    return-object v0
.end method

.method public updateDownloadConfig(Ljava/lang/String;)V
    .locals 3
    .param p1, "config"    # Ljava/lang/String;

    .line 707
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 708
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    .line 709
    .local v0, "parser":Lcom/google/gson/JsonParser;
    iget-object v1, p0, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->mDynamicConfig:Lcom/sec/internal/ims/config/DynamicImsConfig;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonParser;->parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/DynamicImsConfig;->saveDownloadConfig(Lcom/google/gson/JsonObject;)V

    .line 711
    .end local v0    # "parser":Lcom/google/gson/JsonParser;
    :cond_0
    return-void
.end method
