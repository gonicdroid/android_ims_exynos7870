.class public Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;
.super Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing$Stub;
.source "GeolocSharingImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

.field private final mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/gls/GlsModule;)V
    .locals 0
    .param p1, "geoMsg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "module"    # Lcom/sec/internal/ims/gls/GlsModule;

    .line 47
    invoke-direct {p0}, Lcom/gsma/services/rcs/sharing/geoloc/IGeolocSharing$Stub;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    .line 49
    iput-object p2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 50
    return-void
.end method

.method private getGeoInfo(Ljava/lang/String;)Lcom/gsma/services/rcs/Geoloc;
    .locals 20
    .param p1, "extInfo"    # Ljava/lang/String;

    .line 242
    move-object/from16 v0, p1

    if-nez v0, :cond_0

    .line 243
    sget-object v1, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "geolocation extinfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const/4 v1, 0x0

    return-object v1

    .line 247
    :cond_0
    const/4 v1, 0x0

    .line 248
    .local v1, "label":Ljava/lang/String;
    const-wide/16 v2, 0x0

    .local v2, "longitude":D
    const-wide/16 v4, 0x0

    .line 249
    .local v4, "latitude":D
    const-wide/16 v6, 0x0

    .line 250
    .local v6, "expiration":J
    const/4 v8, 0x0

    .line 252
    .local v8, "accuracy":F
    const-string v9, ","

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 253
    .local v9, "info":[Ljava/lang/String;
    const/4 v10, 0x0

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    .line 254
    const/4 v10, 0x1

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 255
    const/4 v10, 0x2

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v8

    .line 256
    const/4 v10, 0x3

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 257
    array-length v10, v9

    const/4 v11, 0x5

    if-eq v10, v11, :cond_1

    .line 258
    const-string v1, ""

    goto :goto_0

    .line 260
    :cond_1
    const/4 v10, 0x4

    aget-object v1, v9, v10

    .line 263
    :goto_0
    new-instance v10, Lcom/gsma/services/rcs/Geoloc;

    move-object v11, v10

    move-object v12, v1

    move-wide v13, v4

    move-wide v15, v2

    move-wide/from16 v17, v6

    move/from16 v19, v8

    invoke-direct/range {v11 .. v19}, Lcom/gsma/services/rcs/Geoloc;-><init>(Ljava/lang/String;DDJF)V

    return-object v10
.end method

.method private translatorRejectReason(Lcom/sec/internal/ims/im/FtRejectReason;)Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;
    .locals 2
    .param p1, "value"    # Lcom/sec/internal/ims/im/FtRejectReason;

    .line 178
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "translatorRejectReason()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl$1;->$SwitchMap$com$sec$internal$ims$im$FtRejectReason:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtRejectReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 185
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0

    .line 181
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->FAILED_INITIATION:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    return-object v0
.end method


# virtual methods
.method public abortSharing()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 230
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Abort session invitation,id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 233
    return-void

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->cancelLocationShare(J)V

    .line 237
    return-void
.end method

.method public acceptInvitation()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 208
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Accept session invitation,id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->acceptLocationShare(J)V

    .line 211
    return-void
.end method

.method public getDirection()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 197
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getDirection()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    return v0
.end method

.method public getGeoloc()Lcom/gsma/services/rcs/Geoloc;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 72
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGeoloc()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getContentType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getExtInfo()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->getGeoInfo(Ljava/lang/String;)Lcom/gsma/services/rcs/Geoloc;

    move-result-object v0

    return-object v0

    .line 78
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMaapTrafficType()Ljava/lang/String;
    .locals 4
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 172
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v0

    .line 173
    .local v0, "maapTrafficType":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMaapTrafficType, maapTrafficType = ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    return-object v0
.end method

.method public getReasonCode()Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 149
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getReasonCode()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    .line 152
    .local v0, "code":Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    .line 153
    .local v1, "cancel":Lcom/sec/internal/ims/im/CancelReason;
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getRejectReason()Lcom/sec/internal/ims/im/FtRejectReason;

    move-result-object v2

    .line 154
    .local v2, "reject":Lcom/sec/internal/ims/im/FtRejectReason;
    if-eqz v2, :cond_0

    .line 155
    invoke-direct {p0, v2}, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->translatorRejectReason(Lcom/sec/internal/ims/im/FtRejectReason;)Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    move-result-object v0

    goto :goto_0

    .line 157
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->translateToReasonCode(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$ReasonCode;

    move-result-object v0

    .line 160
    :goto_0
    return-object v0
.end method

.method public getRemoteContact()Lcom/gsma/services/rcs/contact/ContactId;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 88
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRemoteContact="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    new-instance v0, Lcom/gsma/services/rcs/contact/ContactId;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 93
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSharingId()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 59
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getSharingId()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getState()Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 104
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getState()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INVITED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    .line 107
    .local v0, "state":Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    .line 109
    .local v1, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x1

    if-eq v2, v3, :cond_4

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_0

    const/4 v3, 0x6

    if-eq v2, v3, :cond_4

    const/4 v3, 0x7

    if-eq v2, v3, :cond_0

    .line 134
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INVITED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    goto :goto_0

    .line 127
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v1, :cond_1

    .line 128
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->REJECTED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    goto :goto_0

    .line 129
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v1, :cond_6

    .line 130
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->ABORTED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    goto :goto_0

    .line 123
    :cond_2
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->RINGING:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    .line 124
    goto :goto_0

    .line 120
    :cond_3
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->STARTED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    .line 121
    goto :goto_0

    .line 113
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v1, :cond_5

    .line 114
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INVITED:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    goto :goto_0

    .line 115
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v1, :cond_6

    .line 116
    sget-object v0, Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;->INITIATING:Lcom/gsma/services/rcs/sharing/geoloc/GeolocSharing$State;

    .line 138
    :cond_6
    :goto_0
    return-object v0
.end method

.method public getTimeStamp()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 269
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getTimeStamp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage;->getInsertedTimestamp()J

    move-result-wide v0

    return-wide v0
.end method

.method public rejectInvitation()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 219
    sget-object v0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reject session invitation,id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/GeolocSharingImpl;->mGeoMsg:Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->rejectLocationShare(J)V

    .line 222
    return-void
.end method
