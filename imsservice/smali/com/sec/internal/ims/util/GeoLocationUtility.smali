.class public Lcom/sec/internal/ims/util/GeoLocationUtility;
.super Ljava/lang/Object;
.source "GeoLocationUtility.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static mLocationInfo:Lcom/sec/internal/ims/gls/LocationInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/sec/internal/ims/util/GeoLocationUtility;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    .line 37
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->mLocationInfo:Lcom/sec/internal/ims/gls/LocationInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructData(Landroid/location/Location;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;
    .locals 20
    .param p0, "location"    # Landroid/location/Location;
    .param p1, "providerType"    # Ljava/lang/String;
    .param p2, "mContext"    # Landroid/content/Context;

    .line 85
    move-object/from16 v0, p1

    sget-object v1, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "constructData, providerType : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 88
    .local v1, "latitude":D
    const-wide/16 v3, 0x0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    const-string v5, "N"

    goto :goto_0

    :cond_0
    const-string v5, "S"

    .line 89
    .local v5, "NS":Ljava/lang/String;
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x2

    invoke-static {v1, v2, v7}, Landroid/location/Location;->convert(DI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 91
    .local v6, "slatitude":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    .line 92
    .local v8, "longitude":D
    cmpl-double v3, v8, v3

    if-lez v3, :cond_1

    const-string v3, "E"

    goto :goto_1

    :cond_1
    const-string v3, "W"

    .line 93
    .local v3, "EW":Ljava/lang/String;
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8, v9, v7}, Landroid/location/Location;->convert(DI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 95
    .local v4, "slongitude":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getAccuracy()F

    move-result v7

    .line 96
    .local v7, "accuracy":F
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    .line 99
    .local v10, "locationtime":J
    sget-object v12, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "constructData slatitude "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " slongitude "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " accuracy "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v14, " locationtime "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const/4 v12, 0x5

    .line 103
    .local v12, "minFractionDigits":I
    const/16 v13, 0x154

    .line 104
    .local v13, "maxFractionDigits":I
    invoke-static {}, Ljava/text/NumberFormat;->getInstance()Ljava/text/NumberFormat;

    move-result-object v14

    .line 105
    .local v14, "mNumberFormat":Ljava/text/NumberFormat;
    invoke-virtual {v14, v12}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    .line 106
    invoke-virtual {v14, v13}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 108
    new-instance v15, Lcom/sec/internal/ims/gls/LocationInfo;

    invoke-direct {v15}, Lcom/sec/internal/ims/gls/LocationInfo;-><init>()V

    .line 110
    .local v15, "locationInfo":Lcom/sec/internal/ims/gls/LocationInfo;
    move-object/from16 v16, v3

    .end local v3    # "EW":Ljava/lang/String;
    .local v16, "EW":Ljava/lang/String;
    invoke-virtual {v14, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    .line 111
    invoke-virtual {v14, v8, v9}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    .line 112
    move-object/from16 v17, v4

    .end local v4    # "slongitude":Ljava/lang/String;
    .local v17, "slongitude":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v3

    invoke-virtual {v14, v3, v4}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mAltitude:Ljava/lang/String;

    .line 113
    invoke-static {v7}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mAccuracy:Ljava/lang/String;

    .line 114
    iput-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mProviderType:Ljava/lang/String;

    .line 115
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/GeoLocationUtility;->getInternetDateTimeFormat(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mRetentionExpires:Ljava/lang/String;

    .line 116
    const-string/jumbo v3, "urn:ogc:def:crs:EPSG::4326"

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mSRSName:Ljava/lang/String;

    .line 117
    const-string/jumbo v3, "urn:ogc:def:uom:EPSG::9001"

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mRadiusUOM:Ljava/lang/String;

    .line 118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Android "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mOS:Ljava/lang/String;

    .line 119
    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    .line 121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "urn:uuid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateUuid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mDeviceId:Ljava/lang/String;

    .line 131
    new-instance v3, Landroid/location/Geocoder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    move-object/from16 v0, p2

    invoke-direct {v3, v0, v4}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    .line 132
    .local v3, "geocoder":Landroid/location/Geocoder;
    const/4 v4, 0x0

    .line 134
    .local v4, "addresses":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v18

    if-eqz v18, :cond_7

    .line 135
    invoke-static {v1, v2, v8, v9, v3}, Lcom/sec/internal/ims/util/GeoLocationUtility;->getAddressUsingGeocoder(DDLandroid/location/Geocoder;)Ljava/util/List;

    move-result-object v4

    .line 141
    if-eqz v4, :cond_4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v18

    if-lez v18, :cond_4

    .line 142
    const/4 v0, 0x0

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    .line 143
    .local v0, "address":Landroid/location/Address;
    move-wide/from16 v18, v1

    .end local v1    # "latitude":D
    .local v18, "latitude":D
    invoke-virtual {v0}, Landroid/location/Address;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 144
    invoke-virtual {v0}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA1:Ljava/lang/String;

    .line 145
    invoke-virtual {v0}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA3:Ljava/lang/String;

    .line 146
    invoke-virtual {v0}, Landroid/location/Address;->getThoroughfare()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/location/Address;->getThoroughfare()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 147
    :cond_2
    invoke-virtual {v0}, Landroid/location/Address;->getSubLocality()Ljava/lang/String;

    move-result-object v1

    :goto_2
    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA6:Ljava/lang/String;

    .line 148
    invoke-virtual {v0}, Landroid/location/Address;->getFeatureName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/location/Address;->getFeatureName()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    .line 149
    :cond_3
    invoke-virtual {v0}, Landroid/location/Address;->getPremises()Ljava/lang/String;

    move-result-object v1

    :goto_3
    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mHNO:Ljava/lang/String;

    .line 150
    invoke-virtual {v0}, Landroid/location/Address;->getPostalCode()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mPC:Ljava/lang/String;

    goto :goto_4

    .line 141
    .end local v0    # "address":Landroid/location/Address;
    .end local v18    # "latitude":D
    .restart local v1    # "latitude":D
    :cond_4
    move-wide/from16 v18, v1

    .line 152
    .end local v1    # "latitude":D
    .restart local v18    # "latitude":D
    :goto_4
    sget-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "constructData getAddressUsingGeocoder mCountry : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mA1 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA1:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mA3 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA3:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mA6 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mA6:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mHNO : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mHNO:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " mPC : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mPC:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 162
    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 164
    :cond_5
    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 165
    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    const-string v1, "."

    const-string v2, ","

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLatitude:Ljava/lang/String;

    .line 166
    iget-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v15, Lcom/sec/internal/ims/gls/LocationInfo;->mLongitude:Ljava/lang/String;

    .line 170
    :cond_6
    invoke-static {v15}, Lcom/sec/internal/ims/util/GeoLocationUtility;->updateLocationInfo(Lcom/sec/internal/ims/gls/LocationInfo;)V

    .line 171
    return-object v15

    .line 137
    .end local v18    # "latitude":D
    .restart local v1    # "latitude":D
    :cond_7
    move-wide/from16 v18, v1

    .end local v1    # "latitude":D
    .restart local v18    # "latitude":D
    sget-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    const-string v1, "geocoder is not created"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const/4 v0, 0x0

    return-object v0
.end method

.method public static constructData(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Lcom/sec/internal/ims/gls/LocationInfo;
    .locals 5
    .param p0, "countryIso"    # Ljava/lang/String;
    .param p1, "providerType"    # Ljava/lang/String;
    .param p2, "mContext"    # Landroid/content/Context;

    .line 45
    sget-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "constructData, countryIso : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    const/4 v0, 0x0

    return-object v0

    .line 51
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->mLocationInfo:Lcom/sec/internal/ims/gls/LocationInfo;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 52
    sget-object v0, Lcom/sec/internal/ims/util/GeoLocationUtility;->mLocationInfo:Lcom/sec/internal/ims/gls/LocationInfo;

    return-object v0

    .line 55
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/gls/LocationInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/gls/LocationInfo;-><init>()V

    .line 57
    .local v0, "locationInfo":Lcom/sec/internal/ims/gls/LocationInfo;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 60
    .local v1, "locationtime":J
    iput-object p1, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mProviderType:Ljava/lang/String;

    .line 61
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/GeoLocationUtility;->getInternetDateTimeFormat(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mRetentionExpires:Ljava/lang/String;

    .line 62
    const-string/jumbo v3, "urn:ogc:def:crs:EPSG::4326"

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mSRSName:Ljava/lang/String;

    .line 63
    const-string/jumbo v3, "urn:ogc:def:uom:EPSG::9001"

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mRadiusUOM:Ljava/lang/String;

    .line 64
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Android "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mOS:Ljava/lang/String;

    .line 65
    const-wide/16 v3, 0x3e8

    div-long v3, v1, v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mLocationTime:Ljava/lang/String;

    .line 67
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "urn:uuid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateUuid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mDeviceId:Ljava/lang/String;

    .line 77
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 79
    invoke-static {v0}, Lcom/sec/internal/ims/util/GeoLocationUtility;->updateLocationInfo(Lcom/sec/internal/ims/gls/LocationInfo;)V

    .line 80
    return-object v0
.end method

.method public static getAddressUsingGeocoder(DDLandroid/location/Geocoder;)Ljava/util/List;
    .locals 7
    .param p0, "latitude"    # D
    .param p2, "longitude"    # D
    .param p4, "geocoder"    # Landroid/location/Geocoder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DD",
            "Landroid/location/Geocoder;",
            ")",
            "Ljava/util/List<",
            "Landroid/location/Address;",
            ">;"
        }
    .end annotation

    .line 199
    const/4 v0, 0x0

    .line 201
    .local v0, "addresses":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    const/4 v6, 0x1

    move-object v1, p4

    move-wide v2, p0

    move-wide v4, p2

    :try_start_0
    invoke-virtual/range {v1 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 206
    :goto_0
    goto :goto_1

    .line 204
    :catch_0
    move-exception v1

    .line 205
    .local v1, "e2":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_1

    .line 202
    .end local v1    # "e2":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v1

    .line 203
    .local v1, "e1":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .end local v1    # "e1":Ljava/io/IOException;
    goto :goto_0

    .line 207
    :goto_1
    return-object v0
.end method

.method public static getInternetDateTimeFormat(J)Ljava/lang/String;
    .locals 18
    .param p0, "millis"    # J

    .line 175
    move-wide/from16 v0, p0

    const-string v2, "%2d-%02d-%02dT%02d%s%02d%s%02d.%02dZ"

    .line 176
    .local v2, "TIME_FORMAT":Ljava/lang/String;
    const-string v3, ":"

    .line 178
    .local v3, "TIME_SEPARATOR":Ljava/lang/String;
    const-string v4, "UTC"

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    .line 179
    .local v4, "timeZone":Ljava/util/TimeZone;
    invoke-static {v4}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v5

    .line 180
    .local v5, "calendar":Ljava/util/Calendar;
    const-wide/16 v6, 0x0

    cmp-long v6, v0, v6

    if-eqz v6, :cond_0

    .line 181
    invoke-virtual {v5, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 183
    :cond_0
    const/16 v6, 0x18

    const/16 v7, 0xb

    invoke-virtual {v5, v7, v6}, Ljava/util/Calendar;->add(II)V

    .line 185
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->get(I)I

    move-result v8

    .line 186
    .local v8, "year":I
    const/4 v9, 0x2

    invoke-virtual {v5, v9}, Ljava/util/Calendar;->get(I)I

    move-result v10

    add-int/2addr v10, v6

    .line 187
    .local v10, "month":I
    const/4 v11, 0x5

    invoke-virtual {v5, v11}, Ljava/util/Calendar;->get(I)I

    move-result v12

    .line 188
    .local v12, "day":I
    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    .line 189
    .local v7, "hour":I
    const/16 v13, 0xc

    invoke-virtual {v5, v13}, Ljava/util/Calendar;->get(I)I

    move-result v13

    .line 190
    .local v13, "minute":I
    const/16 v14, 0xd

    invoke-virtual {v5, v14}, Ljava/util/Calendar;->get(I)I

    move-result v14

    .line 191
    .local v14, "second":I
    const/16 v15, 0xe

    invoke-virtual {v5, v15}, Ljava/util/Calendar;->get(I)I

    move-result v15

    div-int/lit8 v15, v15, 0x64

    .line 193
    .local v15, "millisecond":I
    const/16 v11, 0x9

    new-array v11, v11, [Ljava/lang/Object;

    const/16 v16, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v11, v16

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v11, v6

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v11, v9

    const/4 v6, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v6

    const/4 v6, 0x4

    aput-object v3, v11, v6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v9, 0x5

    aput-object v6, v11, v9

    const/4 v6, 0x6

    aput-object v3, v11, v6

    const/4 v6, 0x7

    .line 194
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v6

    const/16 v6, 0x8

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v11, v6

    .line 193
    invoke-static {v2, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    return-object v6
.end method

.method private static declared-synchronized updateLocationInfo(Lcom/sec/internal/ims/gls/LocationInfo;)V
    .locals 1
    .param p0, "locationInfo"    # Lcom/sec/internal/ims/gls/LocationInfo;

    const-class v0, Lcom/sec/internal/ims/util/GeoLocationUtility;

    monitor-enter v0

    .line 40
    :try_start_0
    sput-object p0, Lcom/sec/internal/ims/util/GeoLocationUtility;->mLocationInfo:Lcom/sec/internal/ims/gls/LocationInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    monitor-exit v0

    return-void

    .line 39
    .end local p0    # "locationInfo":Lcom/sec/internal/ims/gls/LocationInfo;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
