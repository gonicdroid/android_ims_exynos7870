.class public Lcom/sec/internal/ims/imsservice/GeolocationController;
.super Landroid/os/Handler;
.source "GeolocationController.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;,
        Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;
    }
.end annotation


# static fields
.field private static final DBG:Z

.field private static final EVENT_EPDG_AVAILABLE:I = 0x5

.field private static final EVENT_READY_LOCATION_SERVICE:I = 0x6

.field private static final EVENT_SERVICE_STATE_CHANGED:I = 0x4

.field public static final EVENT_START_LOCATION_UPDATE:I = 0x1

.field private static final EVENT_START_PERIODIC_LOCATION_UPDATE:I = 0x3

.field public static final EVENT_STOP_LOCATION_UPDATE:I = 0x2

.field private static final INTENT_EPDG_SSID_CHANGED:Ljava/lang/String; = "com.sec.epdg.EPDG_SSID_CHANGED"

.field private static final INTENT_PERIODIC_LOCATION_UPDATE_TIMER_EXPD:Ljava/lang/String; = "com.sec.internal.ims.imsservice.periodic_lu"

.field private static final INTENT_PROVIDERS_CHANGED:Ljava/lang/String; = "android.location.PROVIDERS_CHANGED"

.field private static final LOG_TAG:Ljava/lang/String; = "GeolocationCon"

.field private static mIsReadyLocationService:Z


# instance fields
.field private final LOCATION_REQUEST_TIMEOUT:I

.field private final PERIODIC_LOCATION_TIME:I

.field private mAlarmManager:Landroid/app/AlarmManager;

.field private final mContext:Landroid/content/Context;

.field private mCountryIso:Ljava/lang/String;

.field private mDataRegState:[I

.field private mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

.field private mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

.field private final mIntentListener:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

.field private mIsEpdgAvaialble:[Z

.field private mIsLocationEnabled:Z

.field private mIsLocationEnabledToRestore:Z

.field private mIsRequested:Z

.field private final mLocationManager:Landroid/location/LocationManager;

.field private mLocationUpdateHandler:Landroid/os/Handler;

.field private mLocationUpdateThread:Landroid/os/HandlerThread;

.field private final mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

.field private final mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private mVoiceRegState:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 57
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/GeolocationController;->DBG:Z

    .line 90
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsReadyLocationService:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/sec/internal/ims/util/os/ITelephonyManager;)V
    .locals 6
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 95
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 71
    const v0, 0xafc8

    iput v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->LOCATION_REQUEST_TIMEOUT:I

    .line 72
    const v0, 0x1b7740

    iput v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->PERIODIC_LOCATION_TIME:I

    .line 80
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    .line 84
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    .line 86
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 87
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsRequested:Z

    .line 88
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabled:Z

    .line 89
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    .line 97
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 98
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v2

    .line 100
    .local v2, "simmanagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 102
    .local v3, "phoneCount":I
    new-array v4, v3, [I

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    .line 103
    new-array v4, v3, [I

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mDataRegState:[I

    .line 104
    new-array v4, v3, [Z

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    .line 105
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    const/4 v5, 0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 106
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mDataRegState:[I

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 107
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    invoke-static {v4, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 109
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 110
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    const-string v4, "location"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    .line 111
    new-instance v1, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/imsservice/GeolocationController$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    .line 112
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    const-string v4, "alarm"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mAlarmManager:Landroid/app/AlarmManager;

    .line 114
    new-instance v1, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/imsservice/GeolocationController$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIntentListener:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIntentListener:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->access$200(Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;)V

    .line 116
    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/GeolocationController;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # I

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startPeriodicLocationUpdate(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/imsservice/GeolocationController;)Landroid/location/LocationManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/imsservice/GeolocationController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 55
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabled:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # Z

    .line 55
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabled:Z

    return p1
.end method

.method static synthetic access$1302(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # Z

    .line 55
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    return p1
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # Z

    .line 55
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsRequested:Z

    return p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/GeolocationController;IZ)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # I
    .param p2, "x2"    # Z

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->requestLocationUpdate(IZ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$500()Z
    .locals 1

    .line 55
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/GeolocationController;->DBG:Z

    return v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/GeolocationController;Landroid/location/Location;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # Landroid/location/Location;

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->updateGeolocation(Landroid/location/Location;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/GeolocationController;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/GeolocationController;)[I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    return-object v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/gls/LocationInfo;)Lcom/sec/internal/ims/gls/LocationInfo;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p1, "x1"    # Lcom/sec/internal/ims/gls/LocationInfo;

    .line 55
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    return-object p1
.end method

.method private enableLocationSettings()V
    .locals 3

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    sget-object v1, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    sget-object v1, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/location/LocationManager;->setLocationEnabledForUser(ZLandroid/os/UserHandle;)V

    .line 499
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    sget-object v1, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabled:Z

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableLocationSettings : restore = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    return-void
.end method

.method private getLastKnownLocation()Landroid/location/Location;
    .locals 4

    .line 332
    const/4 v0, 0x0

    .line 334
    .local v0, "lastKnownLocation":Landroid/location/Location;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    const-string v2, "network"

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 337
    goto :goto_0

    .line 335
    :catch_0
    move-exception v1

    .line 336
    .local v1, "e":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 339
    .end local v1    # "e":Ljava/lang/SecurityException;
    :goto_0
    if-nez v0, :cond_0

    .line 341
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    const-string v2, "gps"

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v0, v1

    .line 344
    goto :goto_1

    .line 342
    :catch_1
    move-exception v1

    .line 343
    .restart local v1    # "e":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 347
    .end local v1    # "e":Ljava/lang/SecurityException;
    :cond_0
    :goto_1
    const-string v1, "GeolocationCon"

    if-nez v0, :cond_1

    .line 348
    const-string v2, "can not find lastKnownLocation"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 350
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lastKnownLocation from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :goto_2
    return-object v0
.end method

.method private getRetryRequestLocationIntent(I)Landroid/app/PendingIntent;
    .locals 4
    .param p1, "phoneId"    # I

    .line 533
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 534
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.internal.ims.imsservice.periodic_lu"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 535
    const-string/jumbo v1, "phoneId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 536
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    return-object v1
.end method

.method private isValidLocation(ILandroid/location/Location;)Z
    .locals 11
    .param p1, "phoneId"    # I
    .param p2, "location"    # Landroid/location/Location;

    .line 301
    const-string v0, "GeolocationCon"

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 302
    const-string v2, "isValidLocation : location is null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    return v1

    .line 304
    :cond_0
    invoke-virtual {p2}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 306
    const-string v2, "isValidLocation : location from Mock Provider"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    .line 310
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 312
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 314
    .local v2, "RegMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/16 v3, 0x29

    invoke-static {v0, v3, p1, v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 316
    return v1

    .line 318
    .end local v2    # "RegMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 319
    .local v2, "currentTime":J
    invoke-virtual {p2}, Landroid/location/Location;->getTime()J

    move-result-wide v4

    .line 320
    .local v4, "locationTime":J
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    .line 321
    const-string/jumbo v7, "t_valid_location_time"

    invoke-static {v6, p1, v7, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v6

    .line 322
    .local v6, "validLocationTime":I
    sub-long v7, v2, v4

    int-to-long v9, v6

    cmp-long v7, v7, v9

    if-gtz v7, :cond_2

    const/4 v1, 0x1

    .line 324
    .local v1, "isValid":Z
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isValidLocation(location) ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "ms): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "(Current: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ") (Loc. Info received: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "from provider ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 326
    invoke-virtual {p2}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "])"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 324
    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    return v1
.end method

.method private isValidLocation(ILcom/sec/internal/ims/gls/LocationInfo;)Z
    .locals 12
    .param p1, "phoneId"    # I
    .param p2, "geolocation"    # Lcom/sec/internal/ims/gls/LocationInfo;

    .line 265
    const-string v0, "GeolocationCon"

    const/4 v1, 0x0

    if-nez p2, :cond_0

    .line 266
    const-string v2, "isValidLocation, mGeolocation is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    return v1

    .line 268
    :cond_0
    iget-object v2, p2, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 269
    const-string v2, "isValidLocation, mLocationTime is empty"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    return v1

    .line 271
    :cond_1
    iget-object v2, p2, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 272
    const-string v2, "isValidLocation, mCountry is empty"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    return v1

    .line 274
    :cond_2
    iget-object v2, p2, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 275
    const-string v2, "isValidLocation, mLatitude is empty"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return v1

    .line 277
    :cond_3
    iget-object v2, p2, Lcom/sec/internal/ims/gls/LocationInfo;->mA1:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 278
    const-string v2, "isValidLocation, mA1 is empty"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    return v1

    .line 281
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 282
    .local v2, "currentTime":J
    iget-object v4, p2, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    .line 283
    .local v4, "locationTime":J
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    .line 284
    const-string/jumbo v7, "t_valid_location_time"

    invoke-static {v6, p1, v7, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v6

    .line 286
    .local v6, "validLocationTime":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 287
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_5

    .line 288
    mul-int/lit8 v6, v6, 0x2

    .line 290
    :cond_5
    sub-long v8, v2, v4

    int-to-long v10, v6

    cmp-long v8, v8, v10

    if-gtz v8, :cond_6

    const/4 v1, 0x1

    .line 292
    .local v1, "isValid":Z
    :cond_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isValidLocation(mGeolocation) ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "ms): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "(Current: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ") (Loc. Info received: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    return v1
.end method

.method private msgToString(I)Ljava/lang/String;
    .locals 2
    .param p1, "msg"    # I

    .line 600
    packed-switch p1, :pswitch_data_0

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 612
    :pswitch_0
    const-string v0, "READY_LOCATION_SERVICE"

    return-object v0

    .line 610
    :pswitch_1
    const-string v0, "EPDG_AVAILABLE"

    return-object v0

    .line 608
    :pswitch_2
    const-string v0, "SERVICE_STATE_CHANGED"

    return-object v0

    .line 606
    :pswitch_3
    const-string v0, "START_PERIODIC_LOCATION_UPDATE"

    return-object v0

    .line 604
    :pswitch_4
    const-string v0, "STOP_LOCATION_UPDATE"

    return-object v0

    .line 602
    :pswitch_5
    const-string v0, "START_LOCATION_UPDATE"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private releaseLocationUpdate()V
    .locals 3

    .line 253
    const-string v0, "GeolocationCon"

    const-string/jumbo v1, "releaseLocationUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    const/4 v0, 0x2

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 259
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 256
    :catch_0
    move-exception v1

    .line 257
    .local v1, "e":Ljava/lang/SecurityException;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 259
    .end local v1    # "e":Ljava/lang/SecurityException;
    :goto_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->removeMessages(I)V

    .line 260
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->restoreLocationSettings()V

    .line 261
    nop

    .line 262
    return-void

    .line 259
    :goto_1
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->removeMessages(I)V

    .line 260
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->restoreLocationSettings()V

    throw v1
.end method

.method private requestLocationUpdate(IZ)Z
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "isEmergency"    # Z

    .line 206
    move-object/from16 v1, p0

    move/from16 v2, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestLocationUpdate : isEmergency = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "GeolocationCon"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->enableLocationSettings()V

    .line 221
    if-nez v2, :cond_0

    .line 222
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->updateGeolocationFromLastKnown(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 223
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->restoreLocationSettings()V

    .line 224
    const/4 v0, 0x0

    return v0

    .line 230
    :cond_0
    :try_start_0
    const-string v0, "Trigger location update via locationManager"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    const-string v5, "network"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    invoke-virtual/range {v4 .. v9}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 234
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    const-string v11, "gps"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocationListener:Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;

    invoke-virtual/range {v10 .. v15}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 239
    const/4 v0, 0x2

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v3, 0xafc8

    invoke-virtual {v1, v0, v3, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    goto :goto_0

    .line 241
    :catch_0
    move-exception v0

    .line 242
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 244
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private restoreLocationSettings()V
    .locals 3

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "restoreLocationSettings : restore = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabledToRestore:Z

    sget-object v2, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Landroid/location/LocationManager;->setLocationEnabledForUser(ZLandroid/os/UserHandle;)V

    .line 507
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    sget-object v1, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsLocationEnabled:Z

    .line 508
    return-void
.end method

.method private startPeriodicLocationUpdate(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startPeriodicLocationUpdate("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "), mIsEpdgAvaialble: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    aget-boolean v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " mVoiceRegState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v0, v0, p1

    if-eqz v0, :cond_0

    .line 544
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getRetryRequestLocationIntent(I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 545
    const-string v0, "15min timer start"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mAlarmManager:Landroid/app/AlarmManager;

    const/4 v1, 0x3

    .line 547
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0xdbba0

    add-long/2addr v2, v4

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getRetryRequestLocationIntent(I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 546
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    .line 549
    :cond_0
    return-void
.end method

.method private updateGeolocation(Landroid/location/Location;)V
    .locals 6
    .param p1, "location"    # Landroid/location/Location;

    .line 400
    const-string v0, "GeolocationCon"

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 401
    const-string v1, "ignore mock location"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return-void

    .line 405
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    if-nez v1, :cond_1

    goto/16 :goto_6

    .line 409
    :cond_1
    const-string v1, "DHCP"

    if-nez p1, :cond_2

    .line 410
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateGeolocation : country = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/GeoLocationUtility;->constructData(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v1

    .local v1, "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    goto/16 :goto_3

    .line 413
    .end local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :cond_2
    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v3, "network"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 414
    const-string v2, "DHCP"

    .local v2, "provider":Ljava/lang/String;
    goto :goto_0

    .line 415
    .end local v2    # "provider":Ljava/lang/String;
    :cond_3
    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gps"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 416
    const-string v2, "GPS"

    .restart local v2    # "provider":Ljava/lang/String;
    goto :goto_0

    .line 418
    .end local v2    # "provider":Ljava/lang/String;
    :cond_4
    const-string v2, "DHCP"

    .line 421
    .restart local v2    # "provider":Ljava/lang/String;
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateGeolocation : provider = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", country = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    invoke-static {p1, v2, v3}, Lcom/sec/internal/ims/util/GeoLocationUtility;->constructData(Landroid/location/Location;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v3

    .line 425
    .local v3, "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    if-eqz v3, :cond_8

    iget-object v4, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 426
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 427
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    iput-object v1, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    goto :goto_2

    .line 428
    :cond_5
    iget-object v1, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    .line 429
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    .line 432
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateGeolocation :  latitude = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", longitude = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 430
    :cond_7
    :goto_1
    const/4 v1, 0x0

    .end local v3    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .restart local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    goto :goto_3

    .line 435
    .end local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .restart local v3    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :cond_8
    if-eqz v3, :cond_9

    .line 437
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_a

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    iget-object v5, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 439
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    invoke-static {v4, v1, v5}, Lcom/sec/internal/ims/util/GeoLocationUtility;->constructData(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v1

    .end local v3    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .restart local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    goto :goto_3

    .line 442
    .end local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .restart local v3    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :cond_9
    const-string v1, "geolocation is null!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    .end local v2    # "provider":Ljava/lang/String;
    :cond_a
    :goto_2
    move-object v1, v3

    .end local v3    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    .restart local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :goto_3
    if-nez v1, :cond_b

    .line 447
    const-string/jumbo v2, "updateGeolocation(loc) : geolocation is null. Don\'t update and maintain previous one"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 451
    :cond_b
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 452
    sget-boolean v2, Lcom/sec/internal/ims/imsservice/GeolocationController;->DBG:Z

    if-eqz v2, :cond_c

    .line 453
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateGeolocation(loc) : mGeolocation = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 454
    invoke-virtual {v3}, Lcom/sec/internal/ims/gls/LocationInfo;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 453
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 456
    :cond_c
    const-string/jumbo v2, "updateGeolocation(loc) : mGeolocation = xxx"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    :goto_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 461
    .local v0, "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    if-eqz v0, :cond_d

    .line 462
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->notifyGeolocationUpdate(Lcom/sec/internal/ims/gls/LocationInfo;Z)V

    .line 465
    .end local v0    # "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_d
    :goto_5
    return-void

    .line 406
    .end local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :cond_e
    :goto_6
    return-void
.end method

.method private updateGeolocation(Ljava/lang/String;)V
    .locals 5
    .param p1, "iso"    # Ljava/lang/String;

    .line 357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 361
    .local v0, "RegMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    const-string v2, "DHCP"

    invoke-static {p1, v2, v1}, Lcom/sec/internal/ims/util/GeoLocationUtility;->constructData(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v1

    .line 363
    .local v1, "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    const-string v2, "GeolocationCon"

    if-nez v1, :cond_1

    .line 364
    const-string/jumbo v3, "updateGeolocation(iso) : geolocation is null. Don\'t update and maintain previous one"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 367
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    if-eqz v3, :cond_2

    iget-object v3, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 368
    const-string/jumbo v3, "updateGeolocation(iso) : iso is same as before. Don\'t update and maintain previous one"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 372
    :cond_2
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 373
    sget-boolean v3, Lcom/sec/internal/ims/imsservice/GeolocationController;->DBG:Z

    if-eqz v3, :cond_3

    .line 374
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateGeolocation(iso) : mGeolocation = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 375
    invoke-virtual {v4}, Lcom/sec/internal/ims/gls/LocationInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 374
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 377
    :cond_3
    const-string/jumbo v3, "updateGeolocation(iso) : mGeolocation = xxx"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 381
    .local v2, "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    if-eqz v2, :cond_4

    .line 382
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->notifyGeolocationUpdate(Lcom/sec/internal/ims/gls/LocationInfo;Z)V

    .line 385
    .end local v2    # "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_4
    :goto_1
    return-void

    .line 358
    .end local v0    # "RegMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v1    # "geolocation":Lcom/sec/internal/ims/gls/LocationInfo;
    :cond_5
    :goto_2
    return-void
.end method


# virtual methods
.method public getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;
    .locals 1

    .line 486
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    return-object v0
.end method

.method public getIsReadyLocationService()Z
    .locals 1

    .line 565
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsReadyLocationService:Z

    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage : what = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->msgToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 176
    :pswitch_0
    const-string/jumbo v0, "set mIsReadyLocationService to true"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    sput-boolean v3, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsReadyLocationService:Z

    .line 178
    goto/16 :goto_0

    .line 172
    :pswitch_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v3, :cond_0

    move v2, v3

    :cond_0
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->onEpdgAvailable(IZ)V

    .line 173
    goto/16 :goto_0

    .line 168
    :pswitch_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->onServiceStateChanged(ILcom/sec/internal/ims/util/os/ServiceStateWrapper;)V

    .line 169
    goto :goto_0

    .line 164
    :pswitch_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startPeriodicLocationUpdate(I)V

    .line 165
    goto :goto_0

    .line 159
    :pswitch_4
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->releaseLocationUpdate()V

    .line 160
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsRequested:Z

    .line 161
    goto :goto_0

    .line 130
    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mIsReadyLocationService = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsReadyLocationService:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", hasMessages = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->hasMessages(I)Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_4

    .line 133
    sget-boolean v0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsReadyLocationService:Z

    if-eqz v0, :cond_3

    .line 134
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsRequested:Z

    if-eqz v0, :cond_1

    .line 135
    const-string v0, "Already Requested, Don\'t request location"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 137
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 138
    .local v0, "phoneId":I
    iget v1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v3, :cond_2

    move v2, v3

    :cond_2
    move v1, v2

    .line 140
    .local v1, "isEmergency":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationUpdateHandler:Landroid/os/Handler;

    new-instance v3, Lcom/sec/internal/ims/imsservice/GeolocationController$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController$1;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController;IZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 146
    .end local v0    # "phoneId":I
    .end local v1    # "isEmergency":Z
    goto :goto_0

    .line 150
    :cond_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 151
    invoke-virtual {p0, v3, v0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    .line 150
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 153
    return-void

    .line 183
    :cond_4
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public init()V
    .locals 2

    .line 119
    const-string v0, "GeolocationCon"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationUpdateThread:Landroid/os/HandlerThread;

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationUpdateThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 122
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationUpdateThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationUpdateHandler:Landroid/os/Handler;

    .line 123
    return-void
.end method

.method public isCountryCodeLoaded(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 518
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 519
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 520
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataNetworkType(I)I

    move-result v2

    const/16 v3, 0xd

    if-eq v2, v3, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 521
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isValidLocation(ILcom/sec/internal/ims/gls/LocationInfo;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 522
    const-string v2, "GeolocationCon"

    const-string v3, "isCountryCodeLoaded : location expired, return false"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 524
    const-string v2, ""

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    .line 525
    return v1

    .line 527
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1

    .line 529
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_1
    return v1
.end method

.method public isLocationServiceEnabled()Z
    .locals 3

    .line 511
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mLocationManager:Landroid/location/LocationManager;

    sget-object v1, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v0

    .line 512
    .local v0, "isLocationEnabled":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isLocationServiceEnabled : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GeolocationCon"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    return v0
.end method

.method public notifyEpdgAvailable(II)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "isAvailable"    # I

    .line 707
    const/4 v0, 0x5

    invoke-virtual {p0, v0, p1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessage(Landroid/os/Message;)Z

    .line 708
    return-void
.end method

.method public notifyServiceStateChanged(ILcom/sec/internal/ims/util/os/ServiceStateWrapper;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "serviceState"    # Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    .line 661
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessage(Landroid/os/Message;)Z

    .line 662
    return-void
.end method

.method public onEpdgAvailable(IZ)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "isAvailable"    # Z

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setEpdgAvailable : phoneId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", prevEpdgState =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    aget-boolean v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " curEpdgState : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 714
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    aget-boolean v1, v0, p1

    if-ne p2, v1, :cond_0

    .line 715
    return-void

    .line 717
    :cond_0
    aput-boolean p2, v0, p1

    .line 719
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mContext:Landroid/content/Context;

    .line 720
    const/4 v1, 0x0

    const-string/jumbo v2, "vowifi_need_location_menu"

    invoke-static {v0, p1, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 722
    .local v0, "vowifiNeedLocationMenu":Z
    if-eqz v0, :cond_6

    .line 723
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 725
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mIsEpdgAvaialble:[Z

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_2

    .line 726
    const/4 v3, 0x1

    .line 727
    invoke-virtual {p0, v3, p1, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    .line 726
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessage(Landroid/os/Message;)Z

    .line 729
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isHk()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v1, :cond_6

    .line 730
    :cond_1
    const/4 v1, 0x3

    .line 731
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/32 v3, 0xafc8

    .line 730
    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    .line 734
    :cond_2
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendEmptyMessage(I)Z

    .line 736
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isHk()Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v1, :cond_4

    .line 737
    :cond_3
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->stopPeriodicLocationUpdate(I)V

    .line 741
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->HK3:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_5

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SMARTONE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_5

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMHK:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_5

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CSL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_5

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PCCW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v1, :cond_5

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v1, :cond_6

    .line 743
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v1, v1, p1

    if-eqz v1, :cond_6

    .line 744
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    .line 749
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_6
    :goto_0
    return-void
.end method

.method public onServiceStateChanged(ILcom/sec/internal/ims/util/os/ServiceStateWrapper;)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "serviceState"    # Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceStateChanged("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 667
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    .line 668
    invoke-virtual {p2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v2

    const/16 v3, 0xd

    if-eq v2, v3, :cond_0

    .line 670
    const-string v2, "ignore phone state listener"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    return-void

    .line 673
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onServiceStateChanged : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHk()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_3

    .line 676
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v2, v2, p1

    if-nez v2, :cond_2

    .line 677
    invoke-virtual {p2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v2

    if-eqz v2, :cond_2

    .line 678
    const/4 v2, 0x3

    .line 679
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    const-wide/32 v3, 0x1b7740

    .line 678
    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    .line 680
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v2, v2, p1

    if-eqz v2, :cond_3

    .line 681
    invoke-virtual {p2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v2

    if-nez v2, :cond_3

    .line 682
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->stopPeriodicLocationUpdate(I)V

    .line 686
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    invoke-virtual {p2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v3

    aput v3, v2, p1

    .line 687
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mDataRegState:[I

    invoke-virtual {p2}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v3

    aput v3, v2, p1

    .line 689
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mVoiceRegState:[I

    aget v2, v2, p1

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mDataRegState:[I

    aget v2, v2, p1

    if-nez v2, :cond_4

    goto :goto_1

    .line 702
    :cond_4
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    goto :goto_2

    .line 691
    :cond_5
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v2

    .line 692
    .local v2, "iso":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onServiceStateChanged["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] : mCountryIso = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", iso = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 696
    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    .line 697
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSoftphoneEnabled()Z

    move-result v1

    if-nez v1, :cond_6

    .line 698
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mCountryIso:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->updateGeolocation(Ljava/lang/String;)V

    .line 701
    .end local v2    # "iso":Ljava/lang/String;
    :cond_6
    nop

    .line 704
    :goto_2
    return-void
.end method

.method public setIsReadyLocationService(J)V
    .locals 2
    .param p1, "delayMillis"    # J

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setIsReadyLocationService: delay ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    const/4 v0, 0x6

    invoke-virtual {p0, v0, p1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendEmptyMessageDelayed(IJ)Z

    .line 562
    return-void
.end method

.method public startGeolocationUpdate(IZ)Z
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "isEmergency"    # Z

    .line 186
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZI)Z

    move-result v0

    return v0
.end method

.method public startGeolocationUpdate(IZI)Z
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "isEmergency"    # Z
    .param p3, "delayMills"    # I

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startGeoLocationUpdate isEmergency = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    const/4 v0, 0x0

    .line 193
    .local v0, "trigger":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSoftphoneEnabled()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 196
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isValidLocation(ILcom/sec/internal/ims/gls/LocationInfo;)Z

    move-result v1

    xor-int/2addr v1, v2

    move v0, v1

    goto :goto_1

    .line 194
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 199
    :goto_1
    if-eqz v0, :cond_2

    .line 200
    invoke-virtual {p0, v2, p1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    int-to-long v2, p3

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 202
    :cond_2
    return v0
.end method

.method public stopGeolocationUpdate()V
    .locals 2

    .line 248
    const-string v0, "GeolocationCon"

    const-string/jumbo v1, "stopGeolocationUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendEmptyMessage(I)Z

    .line 250
    return-void
.end method

.method public stopPeriodicLocationUpdate(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 552
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "stopPeriodicLocationUpdate("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeolocationCon"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 554
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHk()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 555
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getRetryRequestLocationIntent(I)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 557
    :cond_1
    return-void
.end method

.method public updateGeolocationFromLastKnown(I)Z
    .locals 7
    .param p1, "phoneId"    # I

    .line 468
    const-string v0, "GeolocationCon"

    const-string/jumbo v1, "updateGeolocationFromLastKnown"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getLastKnownLocation()Landroid/location/Location;

    move-result-object v0

    .line 470
    .local v0, "lastKnownLocation":Landroid/location/Location;
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isValidLocation(ILandroid/location/Location;)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, ""

    if-eqz v1, :cond_0

    .line 471
    const v1, 0x30000033

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 472
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->updateGeolocation(Landroid/location/Location;)V

    .line 473
    return v2

    .line 474
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isValidLocation(ILcom/sec/internal/ims/gls/LocationInfo;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    .line 475
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 476
    .local v1, "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    if-eqz v1, :cond_1

    .line 477
    const v5, 0x30000034

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 478
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController;->mGeolocation:Lcom/sec/internal/ims/gls/LocationInfo;

    invoke-virtual {v1, v3, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->notifyGeolocationUpdate(Lcom/sec/internal/ims/gls/LocationInfo;Z)V

    .line 480
    :cond_1
    return v2

    .line 482
    .end local v1    # "regMan":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_2
    return v4
.end method
