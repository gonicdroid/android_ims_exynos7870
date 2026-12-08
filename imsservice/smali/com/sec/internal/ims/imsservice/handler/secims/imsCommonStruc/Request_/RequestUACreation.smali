.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;
.super Lcom/google/flatbuffers/Table;
.source "RequestUACreation.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/google/flatbuffers/Table;-><init>()V

    return-void
.end method

.method public static addAddHistinfo(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "addHistinfo"    # Z

    .line 523
    const/16 v0, 0x5d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addAudioEngineType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "audioEngineType"    # J

    .line 486
    long-to-int v0, p1

    const/16 v1, 0x3c

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addAuthAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "authAlgOffset"    # I

    .line 442
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addAuthName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "authNameOffset"    # I

    .line 439
    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addConfigDualIms(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "configDualIms"    # J

    .line 530
    long-to-int v0, p1

    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addContactDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "contactDisplayNameOffset"    # I

    .line 460
    const/16 v0, 0x22

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addCurPani(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "curPaniOffset"    # I

    .line 487
    const/16 v0, 0x3d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addDbrTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "dbrTimer"    # J

    .line 515
    long-to-int v0, p1

    const/16 v1, 0x55

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "displayNameOffset"    # I

    .line 458
    const/16 v0, 0x20

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addDomain(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "domainOffset"    # I

    .line 430
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addEarlyMediaRtpTimeoutTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "earlyMediaRtpTimeoutTimer"    # J

    .line 522
    long-to-int v0, p1

    const/16 v1, 0x5c

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addEnableVerstat(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "enableVerstat"    # Z

    .line 543
    const/16 v0, 0x71

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addEncrAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "encrAlgOffset"    # I

    .line 441
    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addFeatureTagList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "featureTagListOffset"    # I

    .line 494
    const/16 v0, 0x42

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addHostname(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "hostnameOffset"    # I

    .line 506
    const/16 v0, 0x4c

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addImMsgTech(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "imMsgTechOffset"    # I

    .line 462
    const/16 v0, 0x24

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addImpi(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "impiOffset"    # I

    .line 429
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addImpu(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "impuOffset"    # I

    .line 428
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addInstanceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "instanceIdOffset"    # I

    .line 461
    const/16 v0, 0x23

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addInterfaceNw(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "interfaceNwOffset"    # I

    .line 426
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addIsCdmalessEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isCdmalessEnabled"    # Z

    .line 478
    const/16 v0, 0x34

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsEmergencySupport(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isEmergencySupport"    # Z

    .line 434
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsEnableGruu(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isEnableGruu"    # Z

    .line 484
    const/16 v0, 0x3a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsEnableSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isEnableSessionId"    # Z

    .line 485
    const/16 v0, 0x3b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsFullCodecOfferRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isFullCodecOfferRequired"    # Z

    .line 507
    const/16 v0, 0x4d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsGcfConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isGcfConfigEnabled"    # Z

    .line 490
    const/16 v0, 0x40

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsIpsec(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isIpsec"    # Z

    .line 435
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsKeepAlive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isKeepAlive"    # Z

    .line 452
    const/16 v0, 0x1a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsMsrpBearerUsed(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isMsrpBearerUsed"    # Z

    .line 501
    const/16 v0, 0x47

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsNsdsServiceEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isNsdsServiceEnabled"    # Z

    .line 497
    const/16 v0, 0x43

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsPrecondEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isPrecondEnabled"    # Z

    .line 453
    const/16 v0, 0x1b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsPrecondInitialSendrecv(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isPrecondInitialSendrecv"    # Z

    .line 454
    const/16 v0, 0x1c

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsPttSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isPttSupported"    # Z

    .line 548
    const/16 v0, 0x76

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsRcsTelephonyFeatureTagRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isRcsTelephonyFeatureTagRequired"    # Z

    .line 508
    const/16 v0, 0x4e

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSameOperatorOnTls(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSameOperatorOnTls"    # Z

    .line 547
    const/16 v0, 0x75

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsServerHeaderEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isServerHeaderEnabled"    # Z

    .line 534
    const/16 v0, 0x68

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSigComp(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSigComp"    # Z

    .line 446
    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSimMobility(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSimMobility"    # Z

    .line 540
    const/16 v0, 0x6e

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSipCompactHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSipCompactHeader"    # Z

    .line 445
    const/16 v0, 0x13

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSipOutbound(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSipOutbound"    # Z

    .line 431
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSoftphoneEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSoftphoneEnabled"    # Z

    .line 477
    const/16 v0, 0x33

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSubscribeReg(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSubscribeReg"    # Z

    .line 503
    const/16 v0, 0x49

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsSubscribeRegEvent(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isSubscribeRegEvent"    # Z

    .line 450
    const/16 v0, 0x18

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsTcpGracefulShutdownEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isTcpGracefulShutdownEnabled"    # Z

    .line 516
    const/16 v0, 0x56

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsVceConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isVceConfigEnabled"    # Z

    .line 489
    const/16 v0, 0x3f

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsXqEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isXqEnabled"    # Z

    .line 510
    const/16 v0, 0x50

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addLastPaniHeader(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "lastPaniHeaderOffset"    # I

    .line 536
    const/16 v0, 0x6a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addMdecType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "mdecType"    # J

    .line 541
    long-to-int v0, p1

    const/16 v1, 0x6f

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addMediaConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "mediaConfigOffset"    # I

    .line 552
    const/16 v0, 0x7a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addMinse(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "minse"    # J

    .line 481
    long-to-int v0, p1

    const/16 v1, 0x37

    const/16 v2, 0x5a

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addMno(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "mno"    # I

    .line 457
    const/16 v0, 0x1f

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addMsrpTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "msrpTransTypeOffset"    # I

    .line 505
    const/16 v0, 0x4b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addMssSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "mssSize"    # J

    .line 479
    long-to-int v0, p1

    const/16 v1, 0x35

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addNeedTransportInContact(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "needTransportInContact"    # Z

    .line 513
    const/16 v0, 0x53

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addNetId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 6
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "netId"    # J

    .line 488
    const/16 v1, 0x3e

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-wide v2, p1

    invoke-virtual/range {v0 .. v5}, Lcom/google/flatbuffers/FlatBufferBuilder;->addLong(IJJ)V

    return-void
.end method

.method public static addPassword(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "passwordOffset"    # I

    .line 440
    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addPdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "pdnOffset"    # I

    .line 427
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "phoneId"    # J

    .line 525
    long-to-int v0, p1

    const/16 v1, 0x5f

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addPrefId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "prefIdOffset"    # I

    .line 437
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addPrivacyHeaderRestricted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "privacyHeaderRestrictedOffset"    # I

    .line 519
    const/16 v0, 0x59

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addProfileId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "profileId"    # J

    .line 498
    long-to-int v0, p1

    const/16 v1, 0x44

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addQParam(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "qParam"    # J

    .line 432
    long-to-int v0, p1

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRat(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "rat"    # J

    .line 514
    long-to-int v0, p1

    const/16 v1, 0x54

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRcsProfile(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "rcsProfileOffset"    # I

    .line 512
    const/16 v0, 0x52

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRealm(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "realmOffset"    # I

    .line 444
    const/16 v0, 0x12

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRegRetryBaseTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "regRetryBaseTime"    # I

    .line 544
    const/16 v0, 0x72

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRegRetryMaxTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "regRetryMaxTime"    # I

    .line 545
    const/16 v0, 0x73

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRegdomain(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "regdomainOffset"    # I

    .line 443
    const/16 v0, 0x11

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRegisterAlgo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "registerAlgoOffset"    # I

    .line 436
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRemoteUriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "remoteUriTypeOffset"    # I

    .line 438
    const/16 v0, 0xc

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRetryInviteOnTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "retryInviteOnTcpReset"    # Z

    .line 542
    const/16 v0, 0x70

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addRingbackTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "ringbackTimer"    # J

    .line 482
    long-to-int v0, p1

    const/16 v1, 0x38

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRingingTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "ringingTimer"    # J

    .line 483
    long-to-int v0, p1

    const/16 v1, 0x39

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addScmVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "scmVersion"    # J

    .line 509
    long-to-int v0, p1

    const/16 v1, 0x4f

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSecureClientPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "secureClientPort"    # J

    .line 447
    long-to-int v0, p1

    const/16 v1, 0x15

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSecureServerPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "secureServerPort"    # J

    .line 448
    long-to-int v0, p1

    const/16 v1, 0x16

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSelectTransportAfterTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "selectTransportAfterTcpResetOffset"    # I

    .line 537
    const/16 v0, 0x6b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addSelfPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "selfPort"    # J

    .line 449
    long-to-int v0, p1

    const/16 v1, 0x17

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addServiceList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "serviceListOffset"    # I

    .line 491
    const/16 v0, 0x41

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addSessionExpires(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "sessionExpires"    # I

    .line 455
    const/16 v0, 0x1d

    const/4 v1, -0x1

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSessionRefresher(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "sessionRefresherOffset"    # I

    .line 456
    const/16 v0, 0x1e

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addSipMobility(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "sipMobility"    # J

    .line 480
    long-to-int v0, p1

    const/16 v1, 0x36

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSrvccVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "srvccVersion"    # J

    .line 538
    long-to-int v0, p1

    const/16 v1, 0x6c

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSslType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "sslType"    # I

    .line 550
    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSubscriberTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "subscriberTimer"    # J

    .line 502
    long-to-int v0, p1

    const/16 v1, 0x48

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSupport183ForIr92v9Precondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "support183ForIr92v9Precondition"    # Z

    .line 529
    const/16 v0, 0x63

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupport199ProvisionalResponse(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "support199ProvisionalResponse"    # Z

    .line 551
    const/16 v0, 0x79

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportAccessType(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportAccessType"    # Z

    .line 535
    const/16 v0, 0x69

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportDualRcs(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportDualRcs"    # Z

    .line 546
    const/16 v0, 0x74

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportEct(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportEct"    # Z

    .line 521
    const/16 v0, 0x5b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportLtePreferred(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportLtePreferred"    # Z

    .line 531
    const/16 v0, 0x65

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportReplaceMerge(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportReplaceMerge"    # Z

    .line 533
    const/16 v0, 0x67

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportSubscribeDialogEvent(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportSubscribeDialogEvent"    # Z

    .line 539
    const/16 v0, 0x6d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportUpgradePrecondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportUpgradePrecondition"    # Z

    .line 532
    const/16 v0, 0x66

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addSupportedGeolocationPhase(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "supportedGeolocationPhase"    # J

    .line 524
    long-to-int v0, p1

    const/16 v1, 0x5e

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTcpRstUacErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "tcpRstUacErrorcode"    # I

    .line 517
    const/16 v0, 0x57

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTcpRstUasErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "tcpRstUasErrorcode"    # I

    .line 518
    const/16 v0, 0x58

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "textMode"    # J

    .line 511
    long-to-int v0, p1

    const/16 v1, 0x51

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimer1(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timer1"    # J

    .line 463
    long-to-int v0, p1

    const/16 v1, 0x25

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimer2(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timer2"    # J

    .line 464
    long-to-int v0, p1

    const/16 v1, 0x26

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimer4(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timer4"    # J

    .line 465
    long-to-int v0, p1

    const/16 v1, 0x27

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerA(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerA"    # J

    .line 466
    long-to-int v0, p1

    const/16 v1, 0x28

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerB(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerB"    # J

    .line 467
    long-to-int v0, p1

    const/16 v1, 0x29

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerC(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerC"    # J

    .line 468
    long-to-int v0, p1

    const/16 v1, 0x2a

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerD(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerD"    # J

    .line 469
    long-to-int v0, p1

    const/16 v1, 0x2b

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerE(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerE"    # J

    .line 470
    long-to-int v0, p1

    const/16 v1, 0x2c

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerF(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerF"    # J

    .line 471
    long-to-int v0, p1

    const/16 v1, 0x2d

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerG(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerG"    # J

    .line 472
    long-to-int v0, p1

    const/16 v1, 0x2e

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerH(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerH"    # J

    .line 473
    long-to-int v0, p1

    const/16 v1, 0x2f

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerI(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerI"    # J

    .line 474
    long-to-int v0, p1

    const/16 v1, 0x30

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerJ(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerJ"    # J

    .line 475
    long-to-int v0, p1

    const/16 v1, 0x31

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerK(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerK"    # J

    .line 476
    long-to-int v0, p1

    const/16 v1, 0x32

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTimerTs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "timerTs"    # J

    .line 500
    long-to-int v0, p1

    const/16 v1, 0x46

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "transTypeOffset"    # I

    .line 433
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addTryReregisterFromKeepalive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "tryReregisterFromKeepalive"    # Z

    .line 549
    const/16 v0, 0x77

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUse183OnProgressIncoming(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "use183OnProgressIncoming"    # Z

    .line 527
    const/16 v0, 0x61

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUseKeepAlive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "useKeepAlive"    # Z

    .line 504
    const/16 v0, 0x4a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUsePemHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "usePemHeader"    # Z

    .line 520
    const/16 v0, 0x5a

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUseProvisionalResponse100rel(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "useProvisionalResponse100rel"    # Z

    .line 526
    const/16 v0, 0x60

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUseQ850causeOn480(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "useQ850causeOn480"    # Z

    .line 528
    const/16 v0, 0x62

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addUserAgent(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "userAgentOffset"    # I

    .line 451
    const/16 v0, 0x19

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addUuid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "uuidOffset"    # I

    .line 459
    const/16 v0, 0x21

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addWifiPreConditionEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "wifiPreConditionEnabled"    # Z

    .line 499
    const/16 v0, 0x45

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static createFeatureTagListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "data"    # [I

    .line 495
    array-length v0, p1

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->startVector(III)V

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_0

    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_0
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endVector()I

    move-result v0

    return v0
.end method

.method public static createRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;IIIIIZJIZZIIIIIIIIIZZJJJZIZZZIIIIIIIIJJJJJJJJJJJJJJZZJJJJJZZJIJZZIIZJZJZJZZIIZZJZJIZJJZIIIZZJZJJZZZZJZZZZZIIJZZJZZIIZZZZIZI)I
    .locals 17
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "interface_nwOffset"    # I
    .param p2, "pdnOffset"    # I
    .param p3, "impuOffset"    # I
    .param p4, "impiOffset"    # I
    .param p5, "domainOffset"    # I
    .param p6, "is_sip_outbound"    # Z
    .param p7, "q_param"    # J
    .param p9, "trans_typeOffset"    # I
    .param p10, "is_emergency_support"    # Z
    .param p11, "is_ipsec"    # Z
    .param p12, "register_algoOffset"    # I
    .param p13, "pref_idOffset"    # I
    .param p14, "remote_uri_typeOffset"    # I
    .param p15, "auth_nameOffset"    # I
    .param p16, "passwordOffset"    # I
    .param p17, "encr_algOffset"    # I
    .param p18, "auth_algOffset"    # I
    .param p19, "regdomainOffset"    # I
    .param p20, "realmOffset"    # I
    .param p21, "is_sip_compact_header"    # Z
    .param p22, "is_sig_comp"    # Z
    .param p23, "secure_client_port"    # J
    .param p25, "secure_server_port"    # J
    .param p27, "self_port"    # J
    .param p29, "is_subscribe_reg_event"    # Z
    .param p30, "user_agentOffset"    # I
    .param p31, "is_keep_alive"    # Z
    .param p32, "is_precond_enabled"    # Z
    .param p33, "is_precond_initial_sendrecv"    # Z
    .param p34, "session_expires"    # I
    .param p35, "session_refresherOffset"    # I
    .param p36, "mno"    # I
    .param p37, "display_nameOffset"    # I
    .param p38, "uuidOffset"    # I
    .param p39, "contact_display_nameOffset"    # I
    .param p40, "instance_idOffset"    # I
    .param p41, "im_msg_techOffset"    # I
    .param p42, "timer_1"    # J
    .param p44, "timer_2"    # J
    .param p46, "timer_4"    # J
    .param p48, "timer_a"    # J
    .param p50, "timer_b"    # J
    .param p52, "timer_c"    # J
    .param p54, "timer_d"    # J
    .param p56, "timer_e"    # J
    .param p58, "timer_f"    # J
    .param p60, "timer_g"    # J
    .param p62, "timer_h"    # J
    .param p64, "timer_i"    # J
    .param p66, "timer_j"    # J
    .param p68, "timer_k"    # J
    .param p70, "is_softphone_enabled"    # Z
    .param p71, "is_cdmaless_enabled"    # Z
    .param p72, "mss_size"    # J
    .param p74, "sip_mobility"    # J
    .param p76, "minse"    # J
    .param p78, "ringback_timer"    # J
    .param p80, "ringing_timer"    # J
    .param p82, "is_enable_gruu"    # Z
    .param p83, "is_enable_session_id"    # Z
    .param p84, "audio_engine_type"    # J
    .param p86, "cur_paniOffset"    # I
    .param p87, "net_id"    # J
    .param p89, "is_vce_config_enabled"    # Z
    .param p90, "is_gcf_config_enabled"    # Z
    .param p91, "service_listOffset"    # I
    .param p92, "feature_tag_listOffset"    # I
    .param p93, "is_nsds_service_enabled"    # Z
    .param p94, "profile_id"    # J
    .param p96, "wifi_pre_condition_enabled"    # Z
    .param p97, "timer_ts"    # J
    .param p99, "is_msrp_bearer_used"    # Z
    .param p100, "subscriber_timer"    # J
    .param p102, "is_subscribe_reg"    # Z
    .param p103, "use_keep_alive"    # Z
    .param p104, "msrp_trans_typeOffset"    # I
    .param p105, "hostnameOffset"    # I
    .param p106, "is_full_codec_offer_required"    # Z
    .param p107, "is_rcs_telephony_feature_tag_required"    # Z
    .param p108, "scm_version"    # J
    .param p110, "is_xq_enabled"    # Z
    .param p111, "text_mode"    # J
    .param p113, "rcs_profileOffset"    # I
    .param p114, "need_transport_in_contact"    # Z
    .param p115, "rat"    # J
    .param p117, "dbr_timer"    # J
    .param p119, "is_tcp_graceful_shutdown_enabled"    # Z
    .param p120, "tcp_rst_uac_errorcode"    # I
    .param p121, "tcp_rst_uas_errorcode"    # I
    .param p122, "privacy_header_restrictedOffset"    # I
    .param p123, "use_pem_header"    # Z
    .param p124, "support_ect"    # Z
    .param p125, "early_media_rtp_timeout_timer"    # J
    .param p127, "add_histinfo"    # Z
    .param p128, "supported_geolocation_phase"    # J
    .param p130, "phone_id"    # J
    .param p132, "use_provisional_response_100rel"    # Z
    .param p133, "use_183_on_progress_incoming"    # Z
    .param p134, "use_q850cause_on_480"    # Z
    .param p135, "support_183_for_ir92v9_precondition"    # Z
    .param p136, "config_dual_ims"    # J
    .param p138, "support_lte_preferred"    # Z
    .param p139, "support_upgrade_precondition"    # Z
    .param p140, "support_replace_merge"    # Z
    .param p141, "is_server_header_enabled"    # Z
    .param p142, "support_access_type"    # Z
    .param p143, "last_pani_headerOffset"    # I
    .param p144, "select_transport_after_tcp_resetOffset"    # I
    .param p145, "srvcc_version"    # J
    .param p147, "support_subscribe_dialog_event"    # Z
    .param p148, "is_sim_mobility"    # Z
    .param p149, "mdec_type"    # J
    .param p151, "retry_invite_on_tcp_reset"    # Z
    .param p152, "enable_verstat"    # Z
    .param p153, "reg_retry_base_time"    # I
    .param p154, "reg_retry_max_time"    # I
    .param p155, "support_dual_rcs"    # Z
    .param p156, "is_same_operator_on_tls"    # Z
    .param p157, "is_ptt_supported"    # Z
    .param p158, "try_reregister_from_keepalive"    # Z
    .param p159, "ssl_type"    # I
    .param p160, "support_199_provisional_response"    # Z
    .param p161, "media_configOffset"    # I

    .line 298
    move-object/from16 v0, p0

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    .line 299
    move-wide/from16 v1, p87

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addNetId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 300
    move/from16 v3, p161

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMediaConfig(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 301
    move/from16 v4, p159

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSslType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 302
    move/from16 v5, p154

    invoke-static {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegRetryMaxTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 303
    move/from16 v6, p153

    invoke-static {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegRetryBaseTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 304
    move-wide/from16 v7, p149

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMdecType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 305
    move-wide/from16 v9, p145

    invoke-static {v0, v9, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSrvccVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 306
    move/from16 v11, p144

    invoke-static {v0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSelectTransportAfterTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 307
    move/from16 v12, p143

    invoke-static {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addLastPaniHeader(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 308
    move-wide/from16 v13, p136

    invoke-static {v0, v13, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addConfigDualIms(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 309
    move-wide/from16 v1, p130

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPhoneId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 310
    move-wide/from16 v1, p128

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportedGeolocationPhase(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 311
    move-wide/from16 v1, p125

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEarlyMediaRtpTimeoutTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 312
    move/from16 v15, p122

    invoke-static {v0, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPrivacyHeaderRestricted(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 313
    move/from16 v1, p121

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTcpRstUasErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 314
    move/from16 v2, p120

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTcpRstUacErrorcode(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 315
    move-wide/from16 v1, p117

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDbrTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 316
    move-wide/from16 v1, p115

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRat(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 317
    move/from16 v1, p113

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRcsProfile(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 318
    move-wide/from16 v1, p111

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTextMode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 319
    move-wide/from16 v1, p108

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addScmVersion(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 320
    move/from16 v1, p105

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addHostname(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 321
    move/from16 v2, p104

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMsrpTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 322
    move-wide/from16 v1, p100

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSubscriberTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 323
    move-wide/from16 v1, p97

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerTs(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 324
    move-wide/from16 v1, p94

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addProfileId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 325
    move/from16 v1, p92

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addFeatureTagList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 326
    move/from16 v2, p91

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addServiceList(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 327
    move/from16 v1, p86

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addCurPani(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 328
    move-wide/from16 v1, p84

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAudioEngineType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 329
    move-wide/from16 v1, p80

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRingingTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 330
    move-wide/from16 v1, p78

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRingbackTimer(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 331
    move-wide/from16 v1, p76

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMinse(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 332
    move-wide/from16 v1, p74

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSipMobility(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 333
    move-wide/from16 v1, p72

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMssSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 334
    move-wide/from16 v1, p68

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerK(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 335
    move-wide/from16 v1, p66

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerJ(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 336
    move-wide/from16 v1, p64

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerI(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 337
    move-wide/from16 v1, p62

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerH(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 338
    move-wide/from16 v1, p60

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerG(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 339
    move-wide/from16 v1, p58

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerF(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 340
    move-wide/from16 v1, p56

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerE(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 341
    move-wide/from16 v1, p54

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerD(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 342
    move-wide/from16 v1, p52

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerC(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 343
    move-wide/from16 v1, p50

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerB(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 344
    move-wide/from16 v1, p48

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimerA(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 345
    move-wide/from16 v1, p46

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer4(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 346
    move-wide/from16 v1, p44

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer2(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 347
    move-wide/from16 v1, p42

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTimer1(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 348
    move/from16 v1, p41

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImMsgTech(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 349
    move/from16 v2, p40

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addInstanceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 350
    move/from16 v1, p39

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addContactDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 351
    move/from16 v1, p38

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUuid(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 352
    move/from16 v1, p37

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDisplayName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 353
    move/from16 v1, p36

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addMno(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 354
    move/from16 v1, p35

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSessionRefresher(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 355
    move/from16 v1, p34

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSessionExpires(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 356
    move/from16 v1, p30

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUserAgent(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 357
    move-wide/from16 v1, p27

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSelfPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 358
    move-wide/from16 v1, p25

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSecureServerPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 359
    move-wide/from16 v1, p23

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSecureClientPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 360
    move/from16 v1, p20

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRealm(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 361
    move/from16 v2, p19

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegdomain(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 362
    move/from16 v1, p18

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAuthAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 363
    move/from16 v1, p17

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEncrAlg(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 364
    move/from16 v1, p16

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPassword(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 365
    move/from16 v1, p15

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAuthName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 366
    move/from16 v1, p14

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRemoteUriType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 367
    move/from16 v1, p13

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPrefId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 368
    move/from16 v1, p12

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRegisterAlgo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 369
    move/from16 v1, p9

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTransType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 370
    move-wide/from16 v1, p7

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addQParam(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 371
    move/from16 v1, p5

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addDomain(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 372
    move/from16 v2, p4

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImpi(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 373
    move/from16 v1, p3

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addImpu(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 374
    move/from16 v1, p2

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addPdn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 375
    invoke-static/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addInterfaceNw(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 376
    move/from16 v1, p160

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupport199ProvisionalResponse(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 377
    move/from16 v1, p158

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addTryReregisterFromKeepalive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 378
    move/from16 v1, p157

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPttSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 379
    move/from16 v1, p156

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSameOperatorOnTls(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 380
    move/from16 v1, p155

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportDualRcs(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 381
    move/from16 v1, p152

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addEnableVerstat(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 382
    move/from16 v1, p151

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addRetryInviteOnTcpReset(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 383
    move/from16 v1, p148

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSimMobility(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 384
    move/from16 v1, p147

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportSubscribeDialogEvent(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 385
    move/from16 v1, p142

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportAccessType(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 386
    move/from16 v1, p141

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsServerHeaderEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 387
    move/from16 v1, p140

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportReplaceMerge(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 388
    move/from16 v1, p139

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportUpgradePrecondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 389
    move/from16 v1, p138

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportLtePreferred(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 390
    move/from16 v1, p135

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupport183ForIr92v9Precondition(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 391
    move/from16 v1, p134

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseQ850causeOn480(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 392
    move/from16 v1, p133

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUse183OnProgressIncoming(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 393
    move/from16 v1, p132

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseProvisionalResponse100rel(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 394
    move/from16 v1, p127

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addAddHistinfo(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 395
    move/from16 v1, p124

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addSupportEct(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 396
    move/from16 v1, p123

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUsePemHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 397
    move/from16 v1, p119

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsTcpGracefulShutdownEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 398
    move/from16 v1, p114

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addNeedTransportInContact(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 399
    move/from16 v1, p110

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsXqEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 400
    move/from16 v1, p107

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsRcsTelephonyFeatureTagRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 401
    move/from16 v1, p106

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsFullCodecOfferRequired(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 402
    move/from16 v1, p103

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addUseKeepAlive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 403
    move/from16 v1, p102

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSubscribeReg(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 404
    move/from16 v1, p99

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsMsrpBearerUsed(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 405
    move/from16 v1, p96

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addWifiPreConditionEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 406
    move/from16 v1, p93

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsNsdsServiceEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 407
    move/from16 v1, p90

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsGcfConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 408
    move/from16 v1, p89

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsVceConfigEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 409
    move/from16 v1, p83

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEnableSessionId(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 410
    move/from16 v1, p82

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEnableGruu(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 411
    move/from16 v1, p71

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsCdmalessEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 412
    move/from16 v1, p70

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSoftphoneEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 413
    move/from16 v1, p33

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPrecondInitialSendrecv(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 414
    move/from16 v1, p32

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsPrecondEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 415
    move/from16 v1, p31

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsKeepAlive(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 416
    move/from16 v1, p29

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSubscribeRegEvent(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 417
    move/from16 v1, p22

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSigComp(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 418
    move/from16 v1, p21

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSipCompactHeader(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 419
    move/from16 v1, p11

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsIpsec(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 420
    move/from16 v1, p10

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsEmergencySupport(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 421
    move/from16 v1, p6

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->addIsSipOutbound(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 422
    invoke-static/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->endRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    return v16
.end method

.method public static createServiceListVector(Lcom/google/flatbuffers/FlatBufferBuilder;[I)I
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "data"    # [I

    .line 492
    array-length v0, p1

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->startVector(III)V

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_0

    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_0
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endVector()I

    move-result v0

    return v0
.end method

.method public static endRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 554
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endObject()I

    move-result v0

    .line 555
    .local v0, "o":I
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 556
    const/4 v1, 0x6

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 557
    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 558
    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 559
    const/16 v1, 0xc

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 560
    const/16 v1, 0x12

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 561
    const/16 v1, 0x18

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 562
    const/16 v1, 0x1a

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 563
    const/16 v1, 0x1c

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 564
    const/16 v1, 0x4a

    invoke-virtual {p0, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->required(II)V

    .line 565
    return v0
.end method

.method public static getRootAsRequestUACreation(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;
    .locals 1
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;-><init>()V

    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->getRootAsRequestUACreation(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;

    move-result-object v0

    return-object v0
.end method

.method public static getRootAsRequestUACreation(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;
    .locals 2
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;
    .param p1, "obj"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;

    .line 13
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;

    move-result-object v0

    return-object v0
.end method

.method public static startFeatureTagListVector(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "numElems"    # I

    .line 496
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startVector(III)V

    return-void
.end method

.method public static startRequestUACreation(Lcom/google/flatbuffers/FlatBufferBuilder;)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 425
    const/16 v0, 0x7b

    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    return-void
.end method

.method public static startServiceListVector(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "numElems"    # I

    .line 493
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startVector(III)V

    return-void
.end method


# virtual methods
.method public __assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__init(ILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public __init(ILjava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public addHistinfo()Z
    .locals 4

    .line 140
    const/16 v0, 0xbe

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public audioEngineType()J
    .locals 5

    .line 99
    const/16 v0, 0x7c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public authAlg()Ljava/lang/String;
    .locals 2

    .line 45
    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public authAlgAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 46
    const/16 v0, 0x24

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public authName()Ljava/lang/String;
    .locals 2

    .line 39
    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public authNameAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 40
    const/16 v0, 0x1e

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public configDualIms()J
    .locals 5

    .line 147
    const/16 v0, 0xcc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public contactDisplayName()Ljava/lang/String;
    .locals 2

    .line 70
    const/16 v0, 0x48

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public contactDisplayNameAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 71
    const/16 v0, 0x48

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public curPani()Ljava/lang/String;
    .locals 2

    .line 100
    const/16 v0, 0x7e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public curPaniAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 101
    const/16 v0, 0x7e

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public dbrTimer()J
    .locals 5

    .line 131
    const/16 v0, 0xae

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public displayName()Ljava/lang/String;
    .locals 2

    .line 66
    const/16 v0, 0x44

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public displayNameAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 67
    const/16 v0, 0x44

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public domain()Ljava/lang/String;
    .locals 2

    .line 25
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public domainAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 26
    const/16 v0, 0xc

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public earlyMediaRtpTimeoutTimer()J
    .locals 5

    .line 139
    const/16 v0, 0xbc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public enableVerstat()Z
    .locals 4

    .line 162
    const/16 v0, 0xe6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public encrAlg()Ljava/lang/String;
    .locals 2

    .line 43
    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public encrAlgAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 44
    const/16 v0, 0x22

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public featureTagList(I)I
    .locals 4
    .param p1, "j"    # I

    .line 107
    const/16 v0, 0x88

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector(I)I

    move-result v2

    mul-int/lit8 v3, p1, 0x4

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public featureTagListAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 109
    const/16 v0, 0x88

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public featureTagListLength()I
    .locals 2

    .line 108
    const/16 v0, 0x88

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_len(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public hostname()Ljava/lang/String;
    .locals 2

    .line 120
    const/16 v0, 0x9c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public hostnameAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 121
    const/16 v0, 0x9c

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public imMsgTech()Ljava/lang/String;
    .locals 2

    .line 74
    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public imMsgTechAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 75
    const/16 v0, 0x4c

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public impi()Ljava/lang/String;
    .locals 2

    .line 23
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public impiAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 24
    const/16 v0, 0xa

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public impu()Ljava/lang/String;
    .locals 2

    .line 21
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public impuAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 22
    const/16 v0, 0x8

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public instanceId()Ljava/lang/String;
    .locals 2

    .line 72
    const/16 v0, 0x4a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public instanceIdAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 73
    const/16 v0, 0x4a

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public interfaceNw()Ljava/lang/String;
    .locals 2

    .line 17
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public interfaceNwAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 18
    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public isCdmalessEnabled()Z
    .locals 4

    .line 91
    const/16 v0, 0x6c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isEmergencySupport()Z
    .locals 4

    .line 31
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isEnableGruu()Z
    .locals 4

    .line 97
    const/16 v0, 0x78

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isEnableSessionId()Z
    .locals 4

    .line 98
    const/16 v0, 0x7a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isFullCodecOfferRequired()Z
    .locals 4

    .line 122
    const/16 v0, 0x9e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isGcfConfigEnabled()Z
    .locals 4

    .line 104
    const/16 v0, 0x84

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isIpsec()Z
    .locals 4

    .line 32
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isKeepAlive()Z
    .locals 4

    .line 59
    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isMsrpBearerUsed()Z
    .locals 4

    .line 114
    const/16 v0, 0x92

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isNsdsServiceEnabled()Z
    .locals 4

    .line 110
    const/16 v0, 0x8a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isPrecondEnabled()Z
    .locals 4

    .line 60
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isPrecondInitialSendrecv()Z
    .locals 4

    .line 61
    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isPttSupported()Z
    .locals 4

    .line 167
    const/16 v0, 0xf0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isRcsTelephonyFeatureTagRequired()Z
    .locals 4

    .line 123
    const/16 v0, 0xa0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSameOperatorOnTls()Z
    .locals 4

    .line 166
    const/16 v0, 0xee

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isServerHeaderEnabled()Z
    .locals 4

    .line 151
    const/16 v0, 0xd4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSigComp()Z
    .locals 4

    .line 52
    const/16 v0, 0x2c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSimMobility()Z
    .locals 4

    .line 159
    const/16 v0, 0xe0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSipCompactHeader()Z
    .locals 4

    .line 51
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSipOutbound()Z
    .locals 4

    .line 27
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSoftphoneEnabled()Z
    .locals 4

    .line 90
    const/16 v0, 0x6a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSubscribeReg()Z
    .locals 4

    .line 116
    const/16 v0, 0x96

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSubscribeRegEvent()Z
    .locals 4

    .line 56
    const/16 v0, 0x34

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isTcpGracefulShutdownEnabled()Z
    .locals 4

    .line 132
    const/16 v0, 0xb0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isVceConfigEnabled()Z
    .locals 4

    .line 103
    const/16 v0, 0x82

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isXqEnabled()Z
    .locals 4

    .line 125
    const/16 v0, 0xa4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public lastPaniHeader()Ljava/lang/String;
    .locals 2

    .line 153
    const/16 v0, 0xd8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public lastPaniHeaderAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 154
    const/16 v0, 0xd8

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public mdecType()J
    .locals 5

    .line 160
    const/16 v0, 0xe2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public mediaConfig()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;
    .locals 1

    .line 171
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;-><init>()V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->mediaConfig(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;

    move-result-object v0

    return-object v0
.end method

.method public mediaConfig(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;
    .locals 3
    .param p1, "obj"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;

    .line 172
    const/16 v0, 0xf8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__indirect(I)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;->__assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation_/MediaConfig;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public minse()J
    .locals 5

    .line 94
    const/16 v0, 0x72

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x5a

    :goto_0
    return-wide v1
.end method

.method public mno()I
    .locals 3

    .line 65
    const/16 v0, 0x42

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public msrpTransType()Ljava/lang/String;
    .locals 2

    .line 118
    const/16 v0, 0x9a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public msrpTransTypeAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 119
    const/16 v0, 0x9a

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public mssSize()J
    .locals 5

    .line 92
    const/16 v0, 0x6e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public needTransportInContact()Z
    .locals 4

    .line 129
    const/16 v0, 0xaa

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public netId()J
    .locals 3

    .line 102
    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v1

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public password()Ljava/lang/String;
    .locals 2

    .line 41
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public passwordAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 42
    const/16 v0, 0x20

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public pdn()Ljava/lang/String;
    .locals 2

    .line 19
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public pdnAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 20
    const/4 v0, 0x6

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public phoneId()J
    .locals 5

    .line 142
    const/16 v0, 0xc2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public prefId()Ljava/lang/String;
    .locals 2

    .line 35
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public prefIdAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 36
    const/16 v0, 0x1a

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public privacyHeaderRestricted()Ljava/lang/String;
    .locals 2

    .line 135
    const/16 v0, 0xb6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public privacyHeaderRestrictedAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 136
    const/16 v0, 0xb6

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public profileId()J
    .locals 5

    .line 111
    const/16 v0, 0x8c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public qParam()J
    .locals 5

    .line 28
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public rat()J
    .locals 5

    .line 130
    const/16 v0, 0xac

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public rcsProfile()Ljava/lang/String;
    .locals 2

    .line 127
    const/16 v0, 0xa8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public rcsProfileAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 128
    const/16 v0, 0xa8

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public realm()Ljava/lang/String;
    .locals 2

    .line 49
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public realmAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 50
    const/16 v0, 0x28

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public regRetryBaseTime()I
    .locals 3

    .line 163
    const/16 v0, 0xe8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public regRetryMaxTime()I
    .locals 3

    .line 164
    const/16 v0, 0xea

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public regdomain()Ljava/lang/String;
    .locals 2

    .line 47
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public regdomainAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 48
    const/16 v0, 0x26

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public registerAlgo()Ljava/lang/String;
    .locals 2

    .line 33
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public registerAlgoAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 34
    const/16 v0, 0x18

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public remoteUriType()Ljava/lang/String;
    .locals 2

    .line 37
    const/16 v0, 0x1c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public remoteUriTypeAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 38
    const/16 v0, 0x1c

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public retryInviteOnTcpReset()Z
    .locals 4

    .line 161
    const/16 v0, 0xe4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public ringbackTimer()J
    .locals 5

    .line 95
    const/16 v0, 0x74

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public ringingTimer()J
    .locals 5

    .line 96
    const/16 v0, 0x76

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public scmVersion()J
    .locals 5

    .line 124
    const/16 v0, 0xa2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public secureClientPort()J
    .locals 5

    .line 53
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public secureServerPort()J
    .locals 5

    .line 54
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public selectTransportAfterTcpReset()Ljava/lang/String;
    .locals 2

    .line 155
    const/16 v0, 0xda

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public selectTransportAfterTcpResetAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 156
    const/16 v0, 0xda

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public selfPort()J
    .locals 5

    .line 55
    const/16 v0, 0x32

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public serviceList(I)Ljava/lang/String;
    .locals 3
    .param p1, "j"    # I

    .line 105
    const/16 v0, 0x86

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector(I)I

    move-result v1

    mul-int/lit8 v2, p1, 0x4

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public serviceListLength()I
    .locals 2

    .line 106
    const/16 v0, 0x86

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_len(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public sessionExpires()I
    .locals 3

    .line 62
    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    return v1
.end method

.method public sessionRefresher()Ljava/lang/String;
    .locals 2

    .line 63
    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public sessionRefresherAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 64
    const/16 v0, 0x40

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public sipMobility()J
    .locals 5

    .line 93
    const/16 v0, 0x70

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public srvccVersion()J
    .locals 5

    .line 157
    const/16 v0, 0xdc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public sslType()I
    .locals 3

    .line 169
    const/16 v0, 0xf4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public subscriberTimer()J
    .locals 5

    .line 115
    const/16 v0, 0x94

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public support183ForIr92v9Precondition()Z
    .locals 4

    .line 146
    const/16 v0, 0xca

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public support199ProvisionalResponse()Z
    .locals 4

    .line 170
    const/16 v0, 0xf6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportAccessType()Z
    .locals 4

    .line 152
    const/16 v0, 0xd6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportDualRcs()Z
    .locals 4

    .line 165
    const/16 v0, 0xec

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportEct()Z
    .locals 4

    .line 138
    const/16 v0, 0xba

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportLtePreferred()Z
    .locals 4

    .line 148
    const/16 v0, 0xce

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportReplaceMerge()Z
    .locals 4

    .line 150
    const/16 v0, 0xd2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportSubscribeDialogEvent()Z
    .locals 4

    .line 158
    const/16 v0, 0xde

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportUpgradePrecondition()Z
    .locals 4

    .line 149
    const/16 v0, 0xd0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public supportedGeolocationPhase()J
    .locals 5

    .line 141
    const/16 v0, 0xc0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public tcpRstUacErrorcode()I
    .locals 3

    .line 133
    const/16 v0, 0xb2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public tcpRstUasErrorcode()I
    .locals 3

    .line 134
    const/16 v0, 0xb4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public textMode()J
    .locals 5

    .line 126
    const/16 v0, 0xa6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timer1()J
    .locals 5

    .line 76
    const/16 v0, 0x4e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timer2()J
    .locals 5

    .line 77
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timer4()J
    .locals 5

    .line 78
    const/16 v0, 0x52

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerA()J
    .locals 5

    .line 79
    const/16 v0, 0x54

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerB()J
    .locals 5

    .line 80
    const/16 v0, 0x56

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerC()J
    .locals 5

    .line 81
    const/16 v0, 0x58

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerD()J
    .locals 5

    .line 82
    const/16 v0, 0x5a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerE()J
    .locals 5

    .line 83
    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerF()J
    .locals 5

    .line 84
    const/16 v0, 0x5e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerG()J
    .locals 5

    .line 85
    const/16 v0, 0x60

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerH()J
    .locals 5

    .line 86
    const/16 v0, 0x62

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerI()J
    .locals 5

    .line 87
    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerJ()J
    .locals 5

    .line 88
    const/16 v0, 0x66

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerK()J
    .locals 5

    .line 89
    const/16 v0, 0x68

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public timerTs()J
    .locals 5

    .line 113
    const/16 v0, 0x90

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public transType()Ljava/lang/String;
    .locals 2

    .line 29
    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public transTypeAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 30
    const/16 v0, 0x12

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public tryReregisterFromKeepalive()Z
    .locals 4

    .line 168
    const/16 v0, 0xf2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public use183OnProgressIncoming()Z
    .locals 4

    .line 144
    const/16 v0, 0xc6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public useKeepAlive()Z
    .locals 4

    .line 117
    const/16 v0, 0x98

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public usePemHeader()Z
    .locals 4

    .line 137
    const/16 v0, 0xb8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public useProvisionalResponse100rel()Z
    .locals 4

    .line 143
    const/16 v0, 0xc4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public useQ850causeOn480()Z
    .locals 4

    .line 145
    const/16 v0, 0xc8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public userAgent()Ljava/lang/String;
    .locals 2

    .line 57
    const/16 v0, 0x36

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public userAgentAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 58
    const/16 v0, 0x36

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public uuid()Ljava/lang/String;
    .locals 2

    .line 68
    const/16 v0, 0x46

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public uuidAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 69
    const/16 v0, 0x46

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public wifiPreConditionEnabled()Z
    .locals 4

    .line 112
    const/16 v0, 0x8e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUACreation;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
