.class public Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;
.super Landroid/os/Handler;
.source "GeolocationUpdateFlow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;,
        Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;,
        Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;
    }
.end annotation


# static fields
.field private static final EVENT_LOCATION_UPDATED:I = 0x3

.field private static final EVENT_LOCATION_UPDATE_TIMEOUT:I = 0x1

.field private static final EVENT_STOP_LOCATION_UPDATE:I = 0x2

.field private static final GPS_LOCATION_REQUEST_TIMEOUT:I = 0xafc8

.field public static final GPS_ONLY:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final NLP_AND_GPS:I = 0x3

.field public static final NLP_ONLY:I


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private mGPSLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

.field private final mLocationManager:Landroid/location/LocationManager;

.field private mLocationUpdateListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;

.field private mNLPLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

.field private mStatus:I

.field private mUserLocationMode:I

.field private mUserLocationProvider:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 67
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContext:Landroid/content/Context;

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    .line 70
    const-string v0, "location"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    .line 71
    new-instance v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;-><init>(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mGPSLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;-><init>(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mNLPLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mStatus:I

    .line 74
    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;

    .line 25
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->getUserLocationSettings()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;
    .param p1, "x1"    # I

    .line 25
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->enforceLocationSettings(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;III)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # I

    .line 25
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->requestLocationUpdates(III)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 25
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;

    .line 25
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->getLastKnownGPSLocation()V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;

    .line 25
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->getLastKnownNLPLocation()V

    return-void
.end method

.method private enforceLocationSettings(I)V
    .locals 3
    .param p1, "provider"    # I

    .line 113
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enforceLocationSettings(): provider = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    const/4 v1, 0x3

    const-string v2, "location_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 117
    const-string v0, "location_providers_allowed"

    if-eqz p1, :cond_2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_1

    const-string v2, "network,gps"

    if-eq p1, v1, :cond_0

    .line 134
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 129
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 132
    goto :goto_0

    .line 124
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "gps"

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 127
    goto :goto_0

    .line 119
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "network"

    invoke-static {v1, v0, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 122
    nop

    .line 139
    :goto_0
    return-void
.end method

.method private getLastKnownGPSLocation()V
    .locals 3

    .line 238
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getLastKnownGPSLocation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "gps"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    .line 242
    .local v0, "loc":Landroid/location/Location;
    if-nez v0, :cond_0

    .line 243
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getLastKnownGPSLocation(): No Last Known Location Available"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    :cond_0
    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->getAddressFromLocation(Landroid/location/Location;)Landroid/location/Address;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z

    .line 247
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->restoreUserLocationSettings()V

    .line 248
    return-void
.end method

.method private getLastKnownNLPLocation()V
    .locals 3

    .line 251
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getLastKnownNLPLocation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "network"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    .line 255
    .local v0, "loc":Landroid/location/Location;
    if-nez v0, :cond_0

    .line 256
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getLastKnownNLPLocation(): No Last Known Location Available"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_0
    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->getAddressFromLocation(Landroid/location/Location;)Landroid/location/Address;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z

    .line 260
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->restoreUserLocationSettings()V

    .line 261
    return-void
.end method

.method private getUserLocationSettings()V
    .locals 3

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "location_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationMode:I

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "location_providers_allowed"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationProvider:Ljava/lang/String;

    .line 147
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUserLocationSettings(): mUserLocationMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mUserLocationProvider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationProvider:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    return-void
.end method

.method private requestLocationUpdates(III)V
    .locals 17
    .param p1, "updateTime"    # I
    .param p2, "accuracy"    # I
    .param p3, "provider"    # I

    .line 184
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "requestLocationUpdates(): updateTime = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", accuracy = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", provider = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    const-string/jumbo v0, "requestLocationUpdates(): NLP enabled"

    const-string v5, "ex ="

    const/4 v6, 0x1

    const/4 v7, 0x3

    const-string v8, "network"

    if-eqz v4, :cond_4

    const-string/jumbo v9, "requestLocationUpdates(): GPS enabled"

    const-string v10, "gps"

    if-eq v4, v6, :cond_2

    .line 211
    :try_start_0
    iget-object v11, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v11, v8}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    iget-object v11, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    .line 212
    invoke-virtual {v11, v10}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 213
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "requestLocationUpdates(): providers are all disabled"

    invoke-static {v0, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z

    .line 215
    return-void

    .line 217
    :cond_0
    iget-object v7, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v7, v8}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 218
    sget-object v7, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v11, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v12, "network"

    int-to-long v13, v2

    int-to-float v15, v3

    iget-object v0, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mNLPLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

    move-object/from16 v16, v0

    invoke-virtual/range {v11 .. v16}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 221
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v0, v10}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 222
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v10, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v11, "gps"

    int-to-long v12, v2

    int-to-float v14, v3

    iget-object v15, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mGPSLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

    invoke-virtual/range {v10 .. v15}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    goto/16 :goto_2

    .line 229
    :catch_0
    move-exception v0

    goto :goto_0

    .line 227
    :catch_1
    move-exception v0

    goto :goto_1

    .line 200
    :cond_2
    iget-object v0, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v0, v10}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 201
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v10, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v11, "gps"

    int-to-long v12, v2

    int-to-float v14, v3

    iget-object v15, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mGPSLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

    invoke-virtual/range {v10 .. v15}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    goto :goto_2

    .line 204
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "requestLocationUpdates(): GPS disabled"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z

    .line 206
    return-void

    .line 190
    :cond_4
    iget-object v9, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v9, v8}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 191
    sget-object v7, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    iget-object v8, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    const-string v9, "network"

    int-to-long v10, v2

    int-to-float v12, v3

    iget-object v13, v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mNLPLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

    invoke-virtual/range {v8 .. v13}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    goto :goto_2

    .line 194
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "requestLocationUpdates(): NLP disabled"

    invoke-static {v0, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    return-void

    .line 230
    .local v0, "e":Ljava/lang/SecurityException;
    :goto_0
    sget-object v7, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 228
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    :goto_1
    sget-object v7, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_6
    :goto_2
    nop

    .line 233
    :goto_3
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "requestLocation(): location req timeout = 45000"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v5, 0xafc8

    invoke-virtual {v1, v0, v5, v6}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 235
    return-void
.end method

.method private restoreUserLocationSettings()V
    .locals 3

    .line 151
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "restoreUserLocationSettings(): mUserLocationMode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mUserLocationProvider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationProvider:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    iget v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationMode:I

    const-string v2, "location_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 155
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mUserLocationProvider:Ljava/lang/String;

    const-string v2, "location_providers_allowed"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 158
    return-void
.end method

.method private startGeolocationUpdate(III)V
    .locals 2
    .param p1, "updateTime"    # I
    .param p2, "accuracy"    # I
    .param p3, "provider"    # I

    .line 161
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$1;-><init>(Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;III)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 171
    .local v0, "t":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 172
    return-void
.end method

.method private stopGeolocationUpdate()V
    .locals 4

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mGPSLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$GPSLocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 177
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mNLPLocationListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$NLPLocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    goto :goto_0

    .line 178
    :catch_0
    move-exception v0

    .line 179
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLocationChanged ex: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method


# virtual methods
.method public getAddressFromLocation(Landroid/location/Location;)Landroid/location/Address;
    .locals 9
    .param p1, "location"    # Landroid/location/Location;

    .line 264
    const-string v0, ", Longitude = "

    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 265
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Geocoder is not present."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    return-object v2

    .line 268
    :cond_0
    if-nez p1, :cond_1

    .line 269
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Location is null."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    return-object v2

    .line 273
    :cond_1
    new-instance v3, Landroid/location/Geocoder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mContext:Landroid/content/Context;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    .line 274
    .local v3, "geocoder":Landroid/location/Geocoder;
    const/4 v1, 0x0

    .line 277
    .local v1, "addresses":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    nop

    .line 278
    :try_start_0
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    .line 279
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    const/4 v8, 0x1

    .line 277
    invoke-virtual/range {v3 .. v8}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 293
    :goto_0
    goto :goto_1

    .line 287
    :catch_0
    move-exception v4

    .line 289
    .local v4, "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    sget-object v5, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid: Latitude = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 289
    invoke-static {v5, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 282
    .end local v4    # "illegalArgumentException":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v4

    .line 284
    .local v4, "ioException":Ljava/io/IOException;
    sget-object v5, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Latitude = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 284
    invoke-static {v5, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v4    # "ioException":Ljava/io/IOException;
    goto :goto_0

    .line 296
    :goto_1
    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    .line 300
    :cond_2
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    return-object v0

    .line 297
    :cond_3
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v4, "No address is found."

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    return-object v2
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 78
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handle msg event: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_0

    .line 99
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 81
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 82
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationUpdateListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/location/Address;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;->onAddressObtained(Landroid/location/Address;)V

    goto :goto_0

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationUpdateListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;->onAddressObtained(Landroid/location/Address;)V

    .line 86
    goto :goto_0

    .line 89
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->stopGeolocationUpdate()V

    .line 90
    goto :goto_0

    .line 93
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->stopGeolocationUpdate()V

    .line 94
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->restoreUserLocationSettings()V

    .line 95
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->sendMessage(Landroid/os/Message;)Z

    .line 96
    nop

    .line 101
    :goto_0
    return-void
.end method

.method public requestGeolocationUpdate(IIILcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;)V
    .locals 3
    .param p1, "updateTime"    # I
    .param p2, "accuracy"    # I
    .param p3, "provider"    # I
    .param p4, "listener"    # Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;

    .line 104
    sget-object v0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestGeolocationUpdate(): mStatus = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget v0, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mStatus:I

    if-nez v0, :cond_0

    .line 108
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->mLocationUpdateListener:Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow$LocationUpdateListener;

    .line 109
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/util/GeolocationUpdateFlow;->startGeolocationUpdate(III)V

    .line 110
    return-void

    .line 106
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Flow has already been started."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
