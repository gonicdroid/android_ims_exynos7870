.class public Lcom/sec/internal/ims/imsservice/ImsServiceStub$BootCompleteReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ImsServiceStub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsServiceStub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BootCompleteReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1960
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1962
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1963
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1964
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ACTION_BOOT_COMPLETED received"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1965
    const/4 v1, 0x1

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1102(Z)Z

    .line 1967
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    .line 1968
    .local v1, "imsServiceStub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    if-eqz v1, :cond_2

    .line 1969
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v2

    .line 1970
    .local v2, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v2, :cond_0

    .line 1971
    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->setIsReadyLocationService(J)V

    .line 1974
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    .line 1975
    .local v3, "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->isImsAvailable()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1976
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->explicitGC()V

    .line 1977
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->bootCompleted()V

    .line 1980
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v4

    .line 1981
    .local v4, "aecMod":Lcom/sec/internal/ims/aec/AECModule;
    if-eqz v4, :cond_2

    .line 1982
    invoke-virtual {v4}, Lcom/sec/internal/ims/aec/AECModule;->bootCompleted()V

    .line 1985
    .end local v2    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    .end local v3    # "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v4    # "aecMod":Lcom/sec/internal/ims/aec/AECModule;
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v2

    .line 1986
    .local v2, "phoneCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v2, :cond_3

    .line 1988
    const-string/jumbo v4, "rcs"

    invoke-static {p1, v4, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    .line 1986
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1991
    .end local v3    # "i":I
    :cond_3
    const/4 v3, 0x0

    const-string/jumbo v4, "ro.product.first_api_level"

    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0x1c

    if-lt v3, v4, :cond_4

    .line 1992
    invoke-static {p1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->migrateToCeStorage(Landroid/content/Context;)Z

    .line 1995
    :cond_4
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1200(Landroid/content/Context;)V

    .line 1997
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->getSmkTimerStatus(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1998
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$100()Ljava/lang/String;

    move-result-object v3

    const-string v4, "has smk timer. start timer again"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    const-wide/32 v3, 0x240c8400

    invoke-static {p1, v3, v4}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->startSmkAlramTimer(Landroid/content/Context;J)V

    .line 2002
    .end local v1    # "imsServiceStub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    .end local v2    # "phoneCount":I
    :cond_5
    return-void
.end method
