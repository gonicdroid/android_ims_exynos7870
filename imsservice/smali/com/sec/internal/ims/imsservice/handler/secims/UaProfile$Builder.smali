.class public Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
.super Ljava/lang/Object;
.source "UaProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field accessToken:Ljava/lang/String;

.field addHistinfo:Z

.field audioEngineType:I

.field authServerUrl:Ljava/lang/String;

.field authalg:Ljava/lang/String;

.field callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

.field capabilities:Lcom/sec/ims/options/Capabilities;

.field contactDisplayName:Ljava/lang/String;

.field curPani:Ljava/lang/String;

.field dbrTimer:I

.field displayName:Ljava/lang/String;

.field domain:Ljava/lang/String;

.field earlyMediaRtpTimeoutTimer:I

.field enableVerstat:Z

.field encralg:Ljava/lang/String;

.field hostname:Ljava/lang/String;

.field iface:Ljava/lang/String;

.field imMsgTech:Ljava/lang/String;

.field impi:Ljava/lang/String;

.field impu:Ljava/lang/String;

.field impuList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field instanceId:Ljava/lang/String;

.field isCdmalessEnabled:Z

.field isEnableGruu:Z

.field isEnableSessionId:Z

.field isFullCodecOfferRequired:Z

.field isGcfConfigEnabled:Z

.field isMsrpBearerUsed:Z

.field isNsdsServiceEnabled:Z

.field isPttSupported:Z

.field isRcsTelephonyFeatureTagRequired:Z

.field isSameOperatorOnTls:Z

.field isSimMobility:Z

.field isSoftphoneEnabled:Z

.field isSubscribeReg:Z

.field isTcpGracefulShutdownEnabled:Z

.field isTransportNeeded:Z

.field isVceConfigEnabled:Z

.field isXqEnabled:Z

.field isemergencysupport:Z

.field isenabletlsforsip:Z

.field isipsec:Z

.field isprecondenabled:Z

.field ispreconinitialsendrecv:Z

.field issipoutbound:Z

.field lastPaniHeader:Ljava/lang/String;

.field mIsServerHeaderEnabled:Z

.field mIsWifiPreConditionEnabled:Z

.field mUseCompactHeader:Z

.field mdecType:I

.field minSe:I

.field mno:Lcom/sec/internal/ims/util/Mno;

.field msrpTransType:Ljava/lang/String;

.field mssSize:I

.field netId:J

.field password:Ljava/lang/String;

.field pcscfIp:Ljava/lang/String;

.field pcscfPort:I

.field pdn:Ljava/lang/String;

.field phoneId:I

.field preferredId:Ljava/lang/String;

.field privacyHeaderRestricted:Ljava/lang/String;

.field profileId:I

.field qparam:I

.field rat:I

.field rcsProfile:Ljava/lang/String;

.field realm:Ljava/lang/String;

.field regExpires:I

.field regRetryBaseTime:I

.field regRetryMaxTime:I

.field registeralgo:Ljava/lang/String;

.field remoteuritype:Lcom/sec/ims/util/ImsUri$UriType;

.field retryInviteOnTcpReset:Z

.field ringbackTimer:I

.field ringingTimer:I

.field scmVersion:I

.field selectTransportAfterTcpReset:Ljava/lang/String;

.field selfPort:I

.field serviceList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sessionexpires:I

.field sessionrefresher:Ljava/lang/String;

.field sipMobility:I

.field srvccVersion:I

.field sslType:I

.field subscriberTimer:I

.field support183ForIr92v9Precondition:Z

.field support199ProvisionalResponse:Z

.field supportAccessType:Z

.field supportDualRcs:Z

.field supportEct:Z

.field supportLtePreferred:Z

.field supportReplaceMerge:Z

.field supportScribeDialogEvent:Z

.field supportUpgradePrecondition:Z

.field supportedGeolocationPhase:I

.field tcpRstUacErrorcode:I

.field tcpRstUasErrorcode:I

.field textMode:I

.field timer1:I

.field timer2:I

.field timer4:I

.field timerA:I

.field timerB:I

.field timerC:I

.field timerD:I

.field timerE:I

.field timerF:I

.field timerG:I

.field timerH:I

.field timerI:I

.field timerJ:I

.field timerK:I

.field timerTS:I

.field transtype:Ljava/lang/String;

.field tryReregisterFromKeepalive:Z

.field use183OnProgressIncoming:Z

.field useKeepAlive:Z

.field usePemHeader:Z

.field useProvisionalResponse100rel:Z

.field useQ850causeOn480:Z

.field userAgent:Ljava/lang/String;

.field uuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newBuilder()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 1

    .line 839
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public addService(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 1
    .param p1, "svc"    # Ljava/lang/String;

    .line 982
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->serviceList:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 983
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->serviceList:Ljava/util/Set;

    .line 986
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->serviceList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 987
    return-object p0
.end method

.method public build()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
    .locals 1

    .line 843
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;)V

    return-object v0
.end method

.method public setAccessToken(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "accessToken"    # Ljava/lang/String;

    .line 1236
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->accessToken:Ljava/lang/String;

    .line 1237
    return-object p0
.end method

.method public setAddHistinfo(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "addHistinfo"    # Z

    .line 1336
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->addHistinfo:Z

    .line 1337
    return-object p0
.end method

.method public setAudioEngineType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "audioEngineType"    # I

    .line 1196
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->audioEngineType:I

    .line 1197
    return-object p0
.end method

.method public setAuthAlg(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "authalg"    # Ljava/lang/String;

    .line 947
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->authalg:Ljava/lang/String;

    .line 948
    return-object p0
.end method

.method public setAuthServerUrl(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "serverUrl"    # Ljava/lang/String;

    .line 1241
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->authServerUrl:Ljava/lang/String;

    .line 1242
    return-object p0
.end method

.method public setCallProfile(Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "callProfile"    # Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    .line 1076
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    .line 1077
    return-object p0
.end method

.method public setContactDisplayName(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "contactDisplayName"    # Ljava/lang/String;

    .line 1051
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->contactDisplayName:Ljava/lang/String;

    .line 1052
    return-object p0
.end method

.method public setCurPani(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "curPani"    # Ljava/lang/String;

    .line 1201
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->curPani:Ljava/lang/String;

    .line 1202
    return-object p0
.end method

.method public setDbrTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "dbrTimer"    # I

    .line 1291
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->dbrTimer:I

    .line 1292
    return-object p0
.end method

.method public setDisplayName(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "displayName"    # Ljava/lang/String;

    .line 1046
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->displayName:Ljava/lang/String;

    .line 1047
    return-object p0
.end method

.method public setDomain(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "domain"    # Ljava/lang/String;

    .line 892
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->domain:Ljava/lang/String;

    .line 893
    return-object p0
.end method

.method public setEanbleVerstat(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enableVerstat"    # Z

    .line 1421
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->enableVerstat:Z

    .line 1422
    return-object p0
.end method

.method public setEarlyMediaRtpTimeoutTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "earlyMediaRtpTimeoutTimer"    # I

    .line 1331
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->earlyMediaRtpTimeoutTimer:I

    .line 1332
    return-object p0
.end method

.method public setEmergencyProfile(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "emergency"    # Z

    .line 972
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isemergencysupport:Z

    .line 973
    return-object p0
.end method

.method public setEncrAlg(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "encralg"    # Ljava/lang/String;

    .line 952
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->encralg:Ljava/lang/String;

    .line 953
    return-object p0
.end method

.method public setGcfConfigEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1211
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isGcfConfigEnabled:Z

    .line 1212
    return-object p0
.end method

.method public setHostname(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "hostname"    # Ljava/lang/String;

    .line 957
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->hostname:Ljava/lang/String;

    .line 958
    return-object p0
.end method

.method public setIface(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "iface"    # Ljava/lang/String;

    .line 852
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->iface:Ljava/lang/String;

    .line 853
    return-object p0
.end method

.method public setImMsgTech(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "msgtech"    # Ljava/lang/String;

    .line 1071
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->imMsgTech:Ljava/lang/String;

    .line 1072
    return-object p0
.end method

.method public setImpi(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "impi"    # Ljava/lang/String;

    .line 867
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impi:Ljava/lang/String;

    .line 868
    return-object p0
.end method

.method public setImpu(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "impu"    # Ljava/lang/String;

    .line 872
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impu:Ljava/lang/String;

    .line 873
    return-object p0
.end method

.method public setInstanceId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "instanceId"    # Ljava/lang/String;

    .line 1061
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->instanceId:Ljava/lang/String;

    .line 1062
    return-object p0
.end method

.method public setIsCdmalessEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1161
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isCdmalessEnabled:Z

    .line 1162
    return-object p0
.end method

.method public setIsEnableGruu(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isEnableGruu"    # Z

    .line 1186
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isEnableGruu:Z

    .line 1187
    return-object p0
.end method

.method public setIsEnableSessionId(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isEnableSessionId"    # Z

    .line 1191
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isEnableSessionId:Z

    .line 1192
    return-object p0
.end method

.method public setIsFullCodecOfferRequired(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isFullOffer"    # Z

    .line 1016
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isFullCodecOfferRequired:Z

    .line 1017
    return-object p0
.end method

.method public setIsIpSec(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isipsec"    # Z

    .line 927
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isipsec:Z

    .line 928
    return-object p0
.end method

.method public setIsRcsTelephonyFeatureTagRequired(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isRcsTelephonyRequired"    # Z

    .line 1011
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isRcsTelephonyFeatureTagRequired:Z

    .line 1012
    return-object p0
.end method

.method public setIsServerHeaderEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "mIsServerHeaderEnabled"    # Z

    .line 937
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mIsServerHeaderEnabled:Z

    .line 938
    return-object p0
.end method

.method public setIsSimMobility(Ljava/lang/Boolean;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 1
    .param p1, "simMo"    # Ljava/lang/Boolean;

    .line 1406
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSimMobility:Z

    .line 1407
    return-object p0
.end method

.method public setIsSoftphoneEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1156
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSoftphoneEnabled:Z

    .line 1157
    return-object p0
.end method

.method public setIsTcpGracefulShutdownEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isTcpGracefulShutdownEnabled"    # Z

    .line 1296
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isTcpGracefulShutdownEnabled:Z

    .line 1297
    return-object p0
.end method

.method public setIsTransportNeeded(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isTransportNeeded"    # Z

    .line 1281
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isTransportNeeded:Z

    .line 1282
    return-object p0
.end method

.method public setIsXqEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1266
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isXqEnabled:Z

    .line 1267
    return-object p0
.end method

.method public setLastPaniHeader(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "lastPaniHeader"    # Ljava/lang/String;

    .line 1386
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->lastPaniHeader:Ljava/lang/String;

    .line 1387
    return-object p0
.end method

.method public setLinkedImpuList(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;"
        }
    .end annotation

    .line 877
    .local p1, "impuList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impuList:Ljava/util/List;

    .line 878
    return-object p0
.end method

.method public setMdecType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "mdecType"    # I

    .line 1411
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mdecType:I

    .line 1412
    return-object p0
.end method

.method public setMinSe(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "minSe"    # I

    .line 1026
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->minSe:I

    .line 1027
    return-object p0
.end method

.method public setMno(Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 996
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mno:Lcom/sec/internal/ims/util/Mno;

    .line 997
    return-object p0
.end method

.method public setMsrpBearerUsed(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "used"    # Z

    .line 1221
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isMsrpBearerUsed:Z

    .line 1222
    return-object p0
.end method

.method public setMsrpTransType(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "msrpTransType"    # Ljava/lang/String;

    .line 1261
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->msrpTransType:Ljava/lang/String;

    .line 1262
    return-object p0
.end method

.method public setMssSize(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "mssSize"    # I

    .line 1166
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mssSize:I

    .line 1167
    return-object p0
.end method

.method public setNetId(J)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "netId"    # J

    .line 857
    iput-wide p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->netId:J

    .line 858
    return-object p0
.end method

.method public setNsdsServiceEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1216
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isNsdsServiceEnabled:Z

    .line 1217
    return-object p0
.end method

.method public setOutboundSip(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "issipoutbound"    # Z

    .line 907
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->issipoutbound:Z

    .line 908
    return-object p0
.end method

.method public setOwnCapabilities(Lcom/sec/ims/options/Capabilities;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "cap"    # Lcom/sec/ims/options/Capabilities;

    .line 991
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->capabilities:Lcom/sec/ims/options/Capabilities;

    .line 992
    return-object p0
.end method

.method public setPassword(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "password"    # Ljava/lang/String;

    .line 902
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->password:Ljava/lang/String;

    .line 903
    return-object p0
.end method

.method public setPcscfIp(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "pcscfIp"    # Ljava/lang/String;

    .line 962
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pcscfIp:Ljava/lang/String;

    .line 963
    return-object p0
.end method

.method public setPcscfPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "pcscfPort"    # I

    .line 967
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pcscfPort:I

    .line 968
    return-object p0
.end method

.method public setPdn(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "pdn"    # Ljava/lang/String;

    .line 862
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pdn:Ljava/lang/String;

    .line 863
    return-object p0
.end method

.method public setPhoneId(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "phoneId"    # I

    .line 1321
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->phoneId:I

    .line 1322
    return-object p0
.end method

.method public setPrecondEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isPrecondEnabled"    # Z

    .line 1001
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isprecondenabled:Z

    .line 1002
    return-object p0
.end method

.method public setPrecondInitialSendrecv(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "isSendrevc"    # Z

    .line 1006
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ispreconinitialsendrecv:Z

    .line 1007
    return-object p0
.end method

.method public setPreferredId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "preferredId"    # Ljava/lang/String;

    .line 882
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->preferredId:Ljava/lang/String;

    .line 883
    return-object p0
.end method

.method public setPrivacyHeaderRestricted(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "privacyHeaderRestricted"    # Ljava/lang/String;

    .line 1311
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->privacyHeaderRestricted:Ljava/lang/String;

    .line 1312
    return-object p0
.end method

.method public setProfileId(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "profileId"    # I

    .line 847
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->profileId:I

    .line 848
    return-object p0
.end method

.method public setPttSupported(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "pttSupported"    # Z

    .line 1451
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isPttSupported:Z

    .line 1452
    return-object p0
.end method

.method public setQparam(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "qparam"    # I

    .line 912
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->qparam:I

    .line 913
    return-object p0
.end method

.method public setRat(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "rat"    # I

    .line 1286
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->rat:I

    .line 1287
    return-object p0
.end method

.method public setRcsProfile(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "rcsProfile"    # Ljava/lang/String;

    .line 1276
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->rcsProfile:Ljava/lang/String;

    .line 1277
    return-object p0
.end method

.method public setRealm(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "realm"    # Ljava/lang/String;

    .line 1066
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->realm:Ljava/lang/String;

    .line 1067
    return-object p0
.end method

.method public setRegExpires(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "regExpires"    # I

    .line 1036
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regExpires:I

    .line 1037
    return-object p0
.end method

.method public setRegRetryBaseTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "time"    # I

    .line 1426
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regRetryBaseTime:I

    .line 1427
    return-object p0
.end method

.method public setRegRetryMaxTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "time"    # I

    .line 1431
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regRetryMaxTime:I

    .line 1432
    return-object p0
.end method

.method public setRegiAlgorithm(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "registeralgo"    # Ljava/lang/String;

    .line 897
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->registeralgo:Ljava/lang/String;

    .line 898
    return-object p0
.end method

.method public setRemoteUriType(Lcom/sec/ims/util/ImsUri$UriType;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "remoteuritype"    # Lcom/sec/ims/util/ImsUri$UriType;

    .line 887
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->remoteuritype:Lcom/sec/ims/util/ImsUri$UriType;

    .line 888
    return-object p0
.end method

.method public setRetryInviteOnTcpReset(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "retryInviteOnTcpReset"    # Z

    .line 1416
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->retryInviteOnTcpReset:Z

    .line 1417
    return-object p0
.end method

.method public setRingbackTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "ringbackTimer"    # I

    .line 1171
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ringbackTimer:I

    .line 1172
    return-object p0
.end method

.method public setRingingTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "ringingTimer"    # I

    .line 1176
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ringingTimer:I

    .line 1177
    return-object p0
.end method

.method public setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "sameOperatorOnTls"    # Z

    .line 1446
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSameOperatorOnTls:Z

    .line 1447
    return-object p0
.end method

.method public setScmVersion(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "scmVersion"    # I

    .line 1256
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->scmVersion:I

    .line 1257
    return-object p0
.end method

.method public setSelectTransportAfterTcpReset(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "selectTransportAfterTcpReset"    # Ljava/lang/String;

    .line 1391
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->selectTransportAfterTcpReset:Ljava/lang/String;

    .line 1392
    return-object p0
.end method

.method public setSelfPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "selfPort"    # I

    .line 1251
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->selfPort:I

    .line 1252
    return-object p0
.end method

.method public setServiceList(Ljava/util/Set;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;"
        }
    .end annotation

    .line 977
    .local p1, "serviceList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->serviceList:Ljava/util/Set;

    .line 978
    return-object p0
.end method

.method public setSessionExpires(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "sessionExpires"    # I

    .line 1021
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sessionexpires:I

    .line 1022
    return-object p0
.end method

.method public setSessionRefresher(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "sessionRefresher"    # Ljava/lang/String;

    .line 1031
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sessionrefresher:Ljava/lang/String;

    .line 1032
    return-object p0
.end method

.method public setSipMobility(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "sipMobility"    # I

    .line 1181
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sipMobility:I

    .line 1182
    return-object p0
.end method

.method public setSrvccVersion(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "srvccVersion"    # I

    .line 1396
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->srvccVersion:I

    .line 1397
    return-object p0
.end method

.method public setSslType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "sslType"    # I

    .line 1456
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sslType:I

    .line 1457
    return-object p0
.end method

.method public setSubscribeDialogEvent(Ljava/lang/Boolean;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 1
    .param p1, "useScribeDialogEvent"    # Ljava/lang/Boolean;

    .line 1401
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportScribeDialogEvent:Z

    .line 1402
    return-object p0
.end method

.method public setSubscribeReg(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1231
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSubscribeReg:Z

    .line 1232
    return-object p0
.end method

.method public setSubscriberTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "subscriberTimer"    # I

    .line 1226
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->subscriberTimer:I

    .line 1227
    return-object p0
.end method

.method public setSupport183ForIr92v9Precondition(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "support183ForIr92v9Precondition"    # Z

    .line 1361
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->support183ForIr92v9Precondition:Z

    .line 1362
    return-object p0
.end method

.method public setSupport199ProvisionalResponse(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "support199ProvisionalResponse"    # Z

    .line 1461
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->support199ProvisionalResponse:Z

    .line 1462
    return-object p0
.end method

.method public setSupportAccessType(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportAccessType"    # Z

    .line 1381
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportAccessType:Z

    .line 1382
    return-object p0
.end method

.method public setSupportDualRcs(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportDualRcs"    # Z

    .line 1436
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportDualRcs:Z

    .line 1437
    return-object p0
.end method

.method public setSupportEct(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportEct"    # Z

    .line 1326
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportEct:Z

    .line 1327
    return-object p0
.end method

.method public setSupportLtePreferred(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportLtePreferred"    # Z

    .line 1366
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportLtePreferred:Z

    .line 1367
    return-object p0
.end method

.method public setSupportReplaceMerge(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportReplaceMerge"    # Z

    .line 1376
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportReplaceMerge:Z

    .line 1377
    return-object p0
.end method

.method public setSupportUpgradePrecondition(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportUpgradePrecondition"    # Z

    .line 1371
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportUpgradePrecondition:Z

    .line 1372
    return-object p0
.end method

.method public setSupportedGeolocationPhase(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "supportedGeolocationPhase"    # I

    .line 1341
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportedGeolocationPhase:I

    .line 1342
    return-object p0
.end method

.method public setTcpRstUacErrorcode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "tcpRstUacErrorcode"    # I

    .line 1301
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tcpRstUacErrorcode:I

    .line 1302
    return-object p0
.end method

.method public setTcpRstUasErrorcode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "tcpRstUasErrorcode"    # I

    .line 1306
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tcpRstUasErrorcode:I

    .line 1307
    return-object p0
.end method

.method public setTextMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "textMode"    # I

    .line 1271
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->textMode:I

    .line 1272
    return-object p0
.end method

.method public setTimer1(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timer1"    # I

    .line 1081
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer1:I

    .line 1082
    return-object p0
.end method

.method public setTimer2(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timer2"    # I

    .line 1086
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer2:I

    .line 1087
    return-object p0
.end method

.method public setTimer4(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timer4"    # I

    .line 1091
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer4:I

    .line 1092
    return-object p0
.end method

.method public setTimerA(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerA"    # I

    .line 1096
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerA:I

    .line 1097
    return-object p0
.end method

.method public setTimerB(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerB"    # I

    .line 1101
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerB:I

    .line 1102
    return-object p0
.end method

.method public setTimerC(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerC"    # I

    .line 1106
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerC:I

    .line 1107
    return-object p0
.end method

.method public setTimerD(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerD"    # I

    .line 1111
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerD:I

    .line 1112
    return-object p0
.end method

.method public setTimerE(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerE"    # I

    .line 1116
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerE:I

    .line 1117
    return-object p0
.end method

.method public setTimerF(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerF"    # I

    .line 1121
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerF:I

    .line 1122
    return-object p0
.end method

.method public setTimerG(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerG"    # I

    .line 1126
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerG:I

    .line 1127
    return-object p0
.end method

.method public setTimerH(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerH"    # I

    .line 1131
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerH:I

    .line 1132
    return-object p0
.end method

.method public setTimerI(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerI"    # I

    .line 1136
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerI:I

    .line 1137
    return-object p0
.end method

.method public setTimerJ(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerJ"    # I

    .line 1141
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerJ:I

    .line 1142
    return-object p0
.end method

.method public setTimerK(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerK"    # I

    .line 1146
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerK:I

    .line 1147
    return-object p0
.end method

.method public setTimerTS(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "timerTS"    # I

    .line 1151
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerTS:I

    .line 1152
    return-object p0
.end method

.method public setTransportType(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "transtype"    # Ljava/lang/String;

    .line 917
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->transtype:Ljava/lang/String;

    .line 918
    return-object p0
.end method

.method public setTryReregisterFromKeepalive(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "tryReregisterFromKeepalive"    # Z

    .line 1441
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tryReregisterFromKeepalive:Z

    .line 1442
    return-object p0
.end method

.method public setUse183OnProgressIncoming(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "use183OnProgressIncoming"    # Z

    .line 1351
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->use183OnProgressIncoming:Z

    .line 1352
    return-object p0
.end method

.method public setUseCompactHeader(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "useCompactHeader"    # Z

    .line 942
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mUseCompactHeader:Z

    .line 943
    return-object p0
.end method

.method public setUseKeepAlive(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1246
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useKeepAlive:Z

    .line 1247
    return-object p0
.end method

.method public setUsePemHeader(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "usePemHeader"    # Z

    .line 1316
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->usePemHeader:Z

    .line 1317
    return-object p0
.end method

.method public setUseProvisionalResponse100rel(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "useProvisionalResponse100rel"    # Z

    .line 1346
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useProvisionalResponse100rel:Z

    .line 1347
    return-object p0
.end method

.method public setUseQ850causeOn480(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "useQ850causeOn480"    # Z

    .line 1356
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useQ850causeOn480:Z

    .line 1357
    return-object p0
.end method

.method public setUseTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "usetls"    # Z

    .line 922
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isenabletlsforsip:Z

    .line 923
    return-object p0
.end method

.method public setUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "userAgent"    # Ljava/lang/String;

    .line 1041
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->userAgent:Ljava/lang/String;

    .line 1042
    return-object p0
.end method

.method public setUuid(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "uuid"    # Ljava/lang/String;

    .line 1056
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->uuid:Ljava/lang/String;

    .line 1057
    return-object p0
.end method

.method public setVceConfigEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "enabled"    # Z

    .line 1206
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isVceConfigEnabled:Z

    .line 1207
    return-object p0
.end method

.method public setWifiPreConditionEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 0
    .param p1, "mIsWifiPreConditionEnabled"    # Z

    .line 932
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mIsWifiPreConditionEnabled:Z

    .line 933
    return-object p0
.end method
