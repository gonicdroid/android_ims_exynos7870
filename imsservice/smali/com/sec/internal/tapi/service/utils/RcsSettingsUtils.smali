.class public Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
.super Ljava/lang/Object;
.source "RcsSettingsUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;
    }
.end annotation


# static fields
.field private static final COUNTRY_AREA_CODE_IDX:I = 0x1

.field private static final COUNTRY_CODE_IDX:I = 0x0

.field private static final COUNTRY_CODE_PREFIX:Ljava/lang/String; = "+"

.field private static final WHERE_CLAUSE:Ljava/lang/String;

.field private static final sCountryCodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sDatabaseUri:Landroid/net/Uri;

.field private static sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "key"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "=?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->WHERE_CLAUSE:Ljava/lang/String;

    .line 60
    sget-object v0, Lcom/gsma/services/rcs/CommonServiceConfiguration$Settings;->CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sDatabaseUri:Landroid/net/Uri;

    .line 81
    new-instance v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$1;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$1;-><init>()V

    sput-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sCountryCodes:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "ctx"    # Landroid/content/Context;

    .line 812
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const-class v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    .line 55
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    .line 813
    iput-object p1, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    .line 814
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    .locals 1

    .line 1016
    sget-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    return-object v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    const-class v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    monitor-enter v0

    .line 1008
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-nez v1, :cond_0

    .line 1009
    new-instance v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-direct {v1, p0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 1010
    sget-object v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-direct {v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->registerSIMListener()V

    .line 1012
    :cond_0
    sget-object v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 1007
    .end local p0    # "ctx":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private registerSIMListener()V
    .locals 3

    .line 1003
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1004
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    new-instance v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;-><init>(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$1;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 1005
    return-void
.end method


# virtual methods
.method public getCountryAreaCode()Ljava/lang/String;
    .locals 1

    .line 1060
    const-string v0, "CountryAreaCode"

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCountryCode()Ljava/lang/String;
    .locals 1

    .line 1056
    const-string v0, "MyCountryCode"

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public loadCCAndAC()V
    .locals 7

    .line 927
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    .line 928
    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 930
    .local v0, "mgr":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v1

    .line 932
    .local v1, "countryCodeIso":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 933
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "setCCAndTc Can\'t read country code from SIM"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    return-void

    .line 936
    :cond_0
    sget-object v2, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sCountryCodes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 937
    .local v2, "countryCodeInfo":[Ljava/lang/String;
    if-nez v2, :cond_1

    .line 938
    iget-object v3, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "there is no country code info about this country: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 939
    return-void

    .line 941
    :cond_1
    const/4 v3, 0x0

    aget-object v3, v2, v3

    .line 942
    .local v3, "val":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "country code "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 943
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 944
    const-string v4, "+"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setCountryCode(Ljava/lang/String;)V

    .line 947
    :cond_2
    array-length v4, v2

    const/4 v5, 0x1

    if-le v4, v5, :cond_3

    .line 948
    aget-object v3, v2, v5

    .line 949
    iget-object v4, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "country area code "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 950
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 951
    invoke-virtual {p0, v3}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setCountryAreaCode(Ljava/lang/String;)V

    .line 954
    :cond_3
    return-void
.end method

.method public readParameter(Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "key"    # Ljava/lang/String;

    .line 874
    sget-object v0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    const-string v1, ""

    if-nez v0, :cond_0

    .line 875
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string v2, "RcsInstance not created"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 876
    return-object v1

    .line 878
    :cond_0
    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object p1, v6, v8

    .line 881
    .local v6, "whereArg":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sDatabaseUri:Landroid/net/Uri;

    const/4 v4, 0x0

    sget-object v5, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->WHERE_CLAUSE:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 883
    .local v2, "c":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 884
    const-string/jumbo v1, "value"

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 885
    .local v1, "result":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "readParameter: %s = %s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v8

    aput-object v1, v5, v0

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 886
    nop

    .line 891
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 886
    return-object v1

    .line 888
    .end local v1    # "result":Ljava/lang/String;
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "readParameter cursor null"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 889
    nop

    .line 891
    if-eqz v2, :cond_2

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 889
    :cond_2
    return-object v1

    .line 881
    :catchall_0
    move-exception v0

    .end local v2    # "c":Landroid/database/Cursor;
    .end local v6    # "whereArg":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    .end local p1    # "key":Ljava/lang/String;
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 891
    .restart local v2    # "c":Landroid/database/Cursor;
    .restart local v6    # "whereArg":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    .restart local p1    # "key":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v2, :cond_3

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v3

    invoke-virtual {v0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw v1
.end method

.method public setConfigValid(Z)V
    .locals 1
    .param p1, "configValid"    # Z

    .line 1038
    const-string v0, "ConfigurationValidity"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 1039
    return-void
.end method

.method public setCountryAreaCode(Ljava/lang/String;)V
    .locals 1
    .param p1, "countryAreaCode"    # Ljava/lang/String;

    .line 1069
    const-string v0, "CountryAreaCode"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)V
    .locals 1
    .param p1, "countryCode"    # Ljava/lang/String;

    .line 1065
    const-string v0, "MyCountryCode"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 1066
    return-void
.end method

.method public setDefaultMessagingMethod(Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;)V
    .locals 2
    .param p1, "method"    # Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;

    .line 1077
    invoke-virtual {p1}, Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DefaultMessagingMethod"

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 1078
    return-void
.end method

.method public setMyContactId(Ljava/lang/String;)V
    .locals 1
    .param p1, "contact"    # Ljava/lang/String;

    .line 1073
    const-string v0, "MyContactId"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    return-void
.end method

.method public setServiceActivated(Z)V
    .locals 1
    .param p1, "serviceActivated"    # Z

    .line 1027
    const-string v0, "ServiceActivated"

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 1028
    return-void
.end method

.method public updateSettings()V
    .locals 11

    .line 958
    const/4 v0, 0x0

    .line 959
    .local v0, "regInfos":[Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    .line 961
    .local v1, "profilesCnt":I
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "updateSettings"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->makeImsService(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    move-object v0, v2

    .line 964
    array-length v2, v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v2

    .line 967
    goto :goto_0

    .line 965
    :catch_0
    move-exception v2

    .line 966
    .local v2, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    .line 969
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "update CONFIGURATION_VALIDITY"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 970
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v4, v2

    goto :goto_1

    :cond_0
    move v4, v3

    :goto_1
    invoke-virtual {p0, v4}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setConfigValid(Z)V

    .line 972
    iget-object v4, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "update MY_CONTACT_ID"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 974
    array-length v4, v0

    move v5, v3

    :goto_2
    if-ge v5, v4, :cond_3

    aget-object v6, v0, v5

    .line 975
    .local v6, "regInfo":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/util/NameAddr;

    .line 976
    .local v8, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v8}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .line 977
    .local v9, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 978
    .local v10, "contactId":Ljava/lang/String;
    if-eqz v10, :cond_1

    .line 979
    invoke-virtual {p0, v10}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setMyContactId(Ljava/lang/String;)V

    .line 980
    iget-object v4, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v10, v5, v3

    .line 981
    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v2

    .line 980
    const-string v2, "Load Number: %s from uri: %s"

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 982
    goto :goto_4

    .line 984
    .end local v8    # "addr":Lcom/sec/ims/util/NameAddr;
    .end local v9    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v10    # "contactId":Ljava/lang/String;
    :cond_1
    goto :goto_3

    .line 974
    .end local v6    # "regInfo":Lcom/sec/ims/ImsRegistration;
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 986
    :cond_3
    :goto_4
    return-void
.end method

.method public updateTapiSettings()V
    .locals 5

    .line 989
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateTapiSettings"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 991
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "rcs"

    invoke-static {v1, v2, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v1, v2

    .line 993
    .local v1, "isRcsEnable":Z
    iget-object v2, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "check isRcsEnabled:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 996
    nop

    .line 997
    if-eqz v1, :cond_1

    sget-object v2, Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;->AUTOMATIC:Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;->NON_RCS:Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;

    .line 996
    :goto_1
    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setDefaultMessagingMethod(Lcom/gsma/services/rcs/CommonServiceConfiguration$MessagingMethod;)V

    .line 998
    invoke-virtual {p0, v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->setServiceActivated(Z)V

    .line 999
    const-string v2, "ServiceAvailable"

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 1000
    return-void
.end method

.method public writeBoolean(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .line 852
    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    return-void
.end method

.method public writeParameter(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 901
    const/4 v0, 0x0

    .line 902
    .local v0, "ret":I
    sget-object v1, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sInstance:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_1

    if-nez p2, :cond_0

    goto :goto_2

    .line 905
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "writeParameter: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 907
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 908
    .local v1, "values":Landroid/content/ContentValues;
    const-string/jumbo v2, "value"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 909
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    .line 914
    .local v2, "whereArgs":[Ljava/lang/String;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->sDatabaseUri:Landroid/net/Uri;

    sget-object v5, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->WHERE_CLAUSE:Ljava/lang/String;

    invoke-virtual {v3, v4, v1, v5, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v3

    .line 919
    :goto_0
    goto :goto_1

    .line 917
    :catch_0
    move-exception v3

    .line 918
    .local v3, "e":Landroid/database/SQLException;
    iget-object v4, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while insert Settings Parameter. "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 915
    .end local v3    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v3

    .line 916
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_0

    .line 920
    :goto_1
    return v0

    .line 903
    .end local v1    # "values":Landroid/content/ContentValues;
    .end local v2    # "whereArgs":[Ljava/lang/String;
    :cond_1
    :goto_2
    return v0
.end method
