.class public Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
.super Ljava/lang/Object;
.source "UaProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    }
.end annotation


# static fields
.field public static final TEXT_MODE_CS_TTY:I = 0x1

.field public static final TEXT_MODE_NONE:I = 0x0

.field public static final TEXT_MODE_PS_TTY:I = 0x2

.field public static final TEXT_MODE_RTT:I = 0x3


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

.field instanceId:Ljava/lang/String;

.field isCdmalessEnabled:Z

.field isEmergencyProfile:Z

.field isEnableGruu:Z

.field isEnableSessionId:Z

.field isFullCodecOfferRequired:Z

.field isGcfConfigEnabled:Z

.field isMsrpBearerUsed:Z

.field isNsdsServiceEnabled:Z

.field isPrecondEnabled:Z

.field isPrecondInitialSendrecv:Z

.field isPttSupported:Z

.field isRcsTelephonyFeatureTagRequired:Z

.field isSameOperatorOnTls:Z

.field isSimMobility:Z

.field isSoftphoneEnabled:Z

.field isSubscribeReg:Z

.field isTcpGracefulShutdownEnabled:Z

.field isTlsEnabled:Z

.field isTransportNeeded:Z

.field isVceConfigEnabled:Z

.field isXqEnabled:Z

.field isipsec:Z

.field issipoutbound:Z

.field lastPaniHeader:Ljava/lang/String;

.field linkedImpuList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field sessionExpires:I

.field sessionRefresher:Ljava/lang/String;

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

.field supportSubscribeDialogEvent:Z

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
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;)V
    .locals 2
    .param p1, "builder"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 570
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->profileId:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->profileId:I

    .line 571
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->iface:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->iface:Ljava/lang/String;

    .line 572
    iget-wide v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->netId:J

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->netId:J

    .line 573
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pdn:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pdn:Ljava/lang/String;

    .line 574
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impi:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impi:Ljava/lang/String;

    .line 575
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impu:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impu:Ljava/lang/String;

    .line 576
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->impuList:Ljava/util/List;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->linkedImpuList:Ljava/util/List;

    .line 577
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->domain:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->domain:Ljava/lang/String;

    .line 578
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->password:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->password:Ljava/lang/String;

    .line 579
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->issipoutbound:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->issipoutbound:Z

    .line 580
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->qparam:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->qparam:I

    .line 581
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->transtype:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->transtype:Ljava/lang/String;

    .line 582
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isemergencysupport:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEmergencyProfile:Z

    .line 583
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isipsec:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    .line 584
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mIsWifiPreConditionEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mIsWifiPreConditionEnabled:Z

    .line 585
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mIsServerHeaderEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mIsServerHeaderEnabled:Z

    .line 586
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mUseCompactHeader:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mUseCompactHeader:Z

    .line 587
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->encralg:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->encralg:Ljava/lang/String;

    .line 588
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->authalg:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->authalg:Ljava/lang/String;

    .line 589
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isenabletlsforsip:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTlsEnabled:Z

    .line 590
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->registeralgo:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->registeralgo:Ljava/lang/String;

    .line 591
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->preferredId:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->preferredId:Ljava/lang/String;

    .line 592
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->remoteuritype:Lcom/sec/ims/util/ImsUri$UriType;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->remoteuritype:Lcom/sec/ims/util/ImsUri$UriType;

    .line 593
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mno:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mno:Lcom/sec/internal/ims/util/Mno;

    .line 595
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->hostname:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->hostname:Ljava/lang/String;

    .line 596
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pcscfIp:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pcscfIp:Ljava/lang/String;

    .line 597
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->pcscfPort:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pcscfPort:I

    .line 598
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->serviceList:Ljava/util/Set;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    .line 600
    :try_start_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->capabilities:Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->capabilities:Lcom/sec/ims/options/Capabilities;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 603
    goto :goto_0

    .line 601
    :catch_0
    move-exception v0

    .line 602
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->capabilities:Lcom/sec/ims/options/Capabilities;

    .line 604
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isprecondenabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPrecondEnabled:Z

    .line 605
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ispreconinitialsendrecv:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPrecondInitialSendrecv:Z

    .line 606
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isRcsTelephonyFeatureTagRequired:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isRcsTelephonyFeatureTagRequired:Z

    .line 607
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isFullCodecOfferRequired:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isFullCodecOfferRequired:Z

    .line 608
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sessionexpires:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sessionExpires:I

    .line 609
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->minSe:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->minSe:I

    .line 610
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sessionrefresher:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sessionRefresher:Ljava/lang/String;

    .line 611
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regExpires:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regExpires:I

    .line 612
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->userAgent:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->userAgent:Ljava/lang/String;

    .line 613
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->displayName:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->displayName:Ljava/lang/String;

    .line 614
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->contactDisplayName:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->contactDisplayName:Ljava/lang/String;

    .line 615
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->uuid:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->uuid:Ljava/lang/String;

    .line 616
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->instanceId:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->instanceId:Ljava/lang/String;

    .line 617
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->realm:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->realm:Ljava/lang/String;

    .line 618
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->imMsgTech:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->imMsgTech:Ljava/lang/String;

    .line 619
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    .line 620
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mssSize:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mssSize:I

    .line 621
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sipMobility:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sipMobility:I

    .line 623
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer1:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer1:I

    .line 624
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer2:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer2:I

    .line 625
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timer4:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer4:I

    .line 626
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerA:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerA:I

    .line 627
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerB:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerB:I

    .line 628
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerC:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerC:I

    .line 629
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerD:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerD:I

    .line 630
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerE:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerE:I

    .line 631
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerF:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerF:I

    .line 632
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerG:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerG:I

    .line 633
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerH:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerH:I

    .line 634
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerI:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerI:I

    .line 635
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerJ:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerJ:I

    .line 636
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerK:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerK:I

    .line 637
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->timerTS:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerTS:I

    .line 639
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSoftphoneEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSoftphoneEnabled:Z

    .line 640
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isCdmalessEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isCdmalessEnabled:Z

    .line 641
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ringbackTimer:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringbackTimer:I

    .line 642
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->ringingTimer:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringingTimer:I

    .line 643
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isEnableGruu:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEnableGruu:Z

    .line 644
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isEnableSessionId:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEnableSessionId:Z

    .line 645
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->audioEngineType:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->audioEngineType:I

    .line 646
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->curPani:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->curPani:Ljava/lang/String;

    .line 647
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isVceConfigEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isVceConfigEnabled:Z

    .line 648
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isGcfConfigEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isGcfConfigEnabled:Z

    .line 649
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isNsdsServiceEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isNsdsServiceEnabled:Z

    .line 650
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isMsrpBearerUsed:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isMsrpBearerUsed:Z

    .line 651
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->subscriberTimer:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->subscriberTimer:I

    .line 652
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSubscribeReg:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSubscribeReg:Z

    .line 653
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->accessToken:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->accessToken:Ljava/lang/String;

    .line 654
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->authServerUrl:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->authServerUrl:Ljava/lang/String;

    .line 655
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useKeepAlive:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useKeepAlive:Z

    .line 656
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->selfPort:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->selfPort:I

    .line 657
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->scmVersion:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->scmVersion:I

    .line 658
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->msrpTransType:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->msrpTransType:Ljava/lang/String;

    .line 659
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isXqEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isXqEnabled:Z

    .line 660
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->textMode:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->textMode:I

    .line 661
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->rcsProfile:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->rcsProfile:Ljava/lang/String;

    .line 662
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isTransportNeeded:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTransportNeeded:Z

    .line 663
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->rat:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->rat:I

    .line 664
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->dbrTimer:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->dbrTimer:I

    .line 665
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isTcpGracefulShutdownEnabled:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTcpGracefulShutdownEnabled:Z

    .line 666
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tcpRstUacErrorcode:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tcpRstUacErrorcode:I

    .line 667
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tcpRstUasErrorcode:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tcpRstUasErrorcode:I

    .line 668
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->privacyHeaderRestricted:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->privacyHeaderRestricted:Ljava/lang/String;

    .line 669
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->usePemHeader:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->usePemHeader:Z

    .line 670
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->phoneId:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->phoneId:I

    .line 671
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportEct:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportEct:Z

    .line 672
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->earlyMediaRtpTimeoutTimer:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->earlyMediaRtpTimeoutTimer:I

    .line 673
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->addHistinfo:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->addHistinfo:Z

    .line 674
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportedGeolocationPhase:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportedGeolocationPhase:I

    .line 675
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useProvisionalResponse100rel:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useProvisionalResponse100rel:Z

    .line 676
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->use183OnProgressIncoming:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->use183OnProgressIncoming:Z

    .line 677
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->useQ850causeOn480:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useQ850causeOn480:Z

    .line 678
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->support183ForIr92v9Precondition:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->support183ForIr92v9Precondition:Z

    .line 679
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportLtePreferred:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportLtePreferred:Z

    .line 680
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportUpgradePrecondition:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportUpgradePrecondition:Z

    .line 681
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportReplaceMerge:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportReplaceMerge:Z

    .line 682
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportAccessType:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportAccessType:Z

    .line 683
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->lastPaniHeader:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->lastPaniHeader:Ljava/lang/String;

    .line 684
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->selectTransportAfterTcpReset:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->selectTransportAfterTcpReset:Ljava/lang/String;

    .line 685
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->srvccVersion:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->srvccVersion:I

    .line 686
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportScribeDialogEvent:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportSubscribeDialogEvent:Z

    .line 687
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSimMobility:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSimMobility:Z

    .line 688
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->mdecType:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mdecType:I

    .line 689
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->retryInviteOnTcpReset:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->retryInviteOnTcpReset:Z

    .line 690
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->enableVerstat:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->enableVerstat:Z

    .line 691
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regRetryBaseTime:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regRetryBaseTime:I

    .line 692
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->regRetryMaxTime:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regRetryMaxTime:I

    .line 693
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->supportDualRcs:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportDualRcs:Z

    .line 694
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->tryReregisterFromKeepalive:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tryReregisterFromKeepalive:Z

    .line 695
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isSameOperatorOnTls:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSameOperatorOnTls:Z

    .line 696
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->isPttSupported:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPttSupported:Z

    .line 697
    iget v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->sslType:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sslType:I

    .line 698
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->support199ProvisionalResponse:Z

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->support199ProvisionalResponse:Z

    .line 699
    return-void
.end method


# virtual methods
.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 426
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getAddHistinfo()Z
    .locals 1

    .line 482
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->addHistinfo:Z

    return v0
.end method

.method public getAudioEngineType()I
    .locals 1

    .line 398
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->audioEngineType:I

    return v0
.end method

.method public getAuthServerUrl()Ljava/lang/String;
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->authServerUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthalg()Ljava/lang/String;
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->authalg:Ljava/lang/String;

    return-object v0
.end method

.method public getCallProfile()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    return-object v0
.end method

.method public getCurPani()Ljava/lang/String;
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->curPani:Ljava/lang/String;

    return-object v0
.end method

.method public getDbrTimer()I
    .locals 1

    .line 450
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->dbrTimer:I

    return v0
.end method

.method public getDomain()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->domain:Ljava/lang/String;

    return-object v0
.end method

.method public getEarlyMediaRtpTimeoutTimer()I
    .locals 1

    .line 486
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->earlyMediaRtpTimeoutTimer:I

    return v0
.end method

.method public getEnableVerstat()Z
    .locals 1

    .line 553
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->enableVerstat:Z

    return v0
.end method

.method public getEncralg()Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->encralg:Ljava/lang/String;

    return-object v0
.end method

.method public getIface()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->iface:Ljava/lang/String;

    return-object v0
.end method

.method public getImpi()Ljava/lang/String;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impi:Ljava/lang/String;

    return-object v0
.end method

.method public getImpu()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impu:Ljava/lang/String;

    return-object v0
.end method

.method public getInstanceId()Ljava/lang/String;
    .locals 1

    .line 414
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->instanceId:Ljava/lang/String;

    return-object v0
.end method

.method public getIsEnableGruu()Z
    .locals 1

    .line 390
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEnableGruu:Z

    return v0
.end method

.method public getIsEnableSessionId()Z
    .locals 1

    .line 394
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEnableSessionId:Z

    return v0
.end method

.method public getIsPttSupported()Z
    .locals 1

    .line 561
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isPttSupported:Z

    return v0
.end method

.method public getIsSameOperatorOnTls()Z
    .locals 1

    .line 559
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSameOperatorOnTls:Z

    return v0
.end method

.method public getIsSimMobility()Z
    .locals 1

    .line 538
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSimMobility:Z

    return v0
.end method

.method public getIsTcpGracefulShutdownEnabled()Z
    .locals 1

    .line 454
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTcpGracefulShutdownEnabled:Z

    return v0
.end method

.method public getIsTransportNeeded()Z
    .locals 1

    .line 442
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTransportNeeded:Z

    return v0
.end method

.method public getIsXqEnabled()Z
    .locals 1

    .line 434
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isXqEnabled:Z

    return v0
.end method

.method public getLastPaniHeader()Ljava/lang/String;
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->lastPaniHeader:Ljava/lang/String;

    return-object v0
.end method

.method public getLinkedImpuList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->linkedImpuList:Ljava/util/List;

    return-object v0
.end method

.method public getMdecType()I
    .locals 1

    .line 542
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mdecType:I

    return v0
.end method

.method public getMno()Lcom/sec/internal/ims/util/Mno;
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method public getMssSize()I
    .locals 1

    .line 378
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mssSize:I

    return v0
.end method

.method public getNetId()J
    .locals 2

    .line 170
    iget-wide v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->netId:J

    return-wide v0
.end method

.method public getOwnCapabilities()Lcom/sec/ims/options/Capabilities;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->capabilities:Lcom/sec/ims/options/Capabilities;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPcscfIp()Ljava/lang/String;
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pcscfIp:Ljava/lang/String;

    return-object v0
.end method

.method public getPcscfPort()I
    .locals 1

    .line 266
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pcscfPort:I

    return v0
.end method

.method public getPdn()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pdn:Ljava/lang/String;

    return-object v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 474
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->phoneId:I

    return v0
.end method

.method public getPrivacyHeaderRestricted()Ljava/lang/String;
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->privacyHeaderRestricted:Ljava/lang/String;

    return-object v0
.end method

.method public getProfileId()I
    .locals 1

    .line 162
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->profileId:I

    return v0
.end method

.method public getQparam()I
    .locals 1

    .line 206
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->qparam:I

    return v0
.end method

.method public getRat()I
    .locals 1

    .line 446
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->rat:I

    return v0
.end method

.method public getRcsProfile()Ljava/lang/String;
    .locals 1

    .line 438
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->rcsProfile:Ljava/lang/String;

    return-object v0
.end method

.method public getRegExpires()I
    .locals 1

    .line 270
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regExpires:I

    return v0
.end method

.method public getRegRetryBaseTime()I
    .locals 1

    .line 549
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regRetryBaseTime:I

    return v0
.end method

.method public getRegRetryMaxTime()I
    .locals 1

    .line 551
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->regRetryMaxTime:I

    return v0
.end method

.method public getRegisteralgo()Ljava/lang/String;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->registeralgo:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoteuritype()Lcom/sec/ims/util/ImsUri$UriType;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->remoteuritype:Lcom/sec/ims/util/ImsUri$UriType;

    return-object v0
.end method

.method public getRetryInviteOnTcpReset()Z
    .locals 1

    .line 546
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->retryInviteOnTcpReset:Z

    return v0
.end method

.method public getRingbackTimer()I
    .locals 1

    .line 382
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringbackTimer:I

    return v0
.end method

.method public getRingingTimer()I
    .locals 1

    .line 386
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->ringingTimer:I

    return v0
.end method

.method public getSelectTransportAfterTcpReset()Ljava/lang/String;
    .locals 1

    .line 530
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->selectTransportAfterTcpReset:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceList()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    return-object v0
.end method

.method public getSipMobility()I
    .locals 1

    .line 306
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sipMobility:I

    return v0
.end method

.method public getSrvccVersion()I
    .locals 1

    .line 534
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->srvccVersion:I

    return v0
.end method

.method public getSslType()I
    .locals 1

    .line 563
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->sslType:I

    return v0
.end method

.method public getSupport183ForIr92v9Precondition()Z
    .locals 1

    .line 506
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->support183ForIr92v9Precondition:Z

    return v0
.end method

.method public getSupport199ProvisionalResponse()Z
    .locals 1

    .line 566
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->support199ProvisionalResponse:Z

    return v0
.end method

.method public getSupportAccessType()Z
    .locals 1

    .line 522
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportAccessType:Z

    return v0
.end method

.method public getSupportDualRcs()Z
    .locals 1

    .line 555
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportDualRcs:Z

    return v0
.end method

.method public getSupportEct()Z
    .locals 1

    .line 478
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportEct:Z

    return v0
.end method

.method public getSupportLtePreferred()Z
    .locals 1

    .line 510
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportLtePreferred:Z

    return v0
.end method

.method public getSupportReplaceMerge()Z
    .locals 1

    .line 518
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportReplaceMerge:Z

    return v0
.end method

.method public getSupportUpgradePrecondition()Z
    .locals 1

    .line 514
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportUpgradePrecondition:Z

    return v0
.end method

.method public getSupportedGeolocationPhase()I
    .locals 1

    .line 490
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->supportedGeolocationPhase:I

    return v0
.end method

.method public getTcpRstUacErrorcode()I
    .locals 1

    .line 458
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tcpRstUacErrorcode:I

    return v0
.end method

.method public getTcpRstUasErrorcode()I
    .locals 1

    .line 462
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tcpRstUasErrorcode:I

    return v0
.end method

.method public getTextMode()I
    .locals 1

    .line 402
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->textMode:I

    return v0
.end method

.method public getTimer1()I
    .locals 1

    .line 318
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer1:I

    return v0
.end method

.method public getTimer2()I
    .locals 1

    .line 322
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer2:I

    return v0
.end method

.method public getTimer4()I
    .locals 1

    .line 326
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timer4:I

    return v0
.end method

.method public getTimerA()I
    .locals 1

    .line 330
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerA:I

    return v0
.end method

.method public getTimerB()I
    .locals 1

    .line 334
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerB:I

    return v0
.end method

.method public getTimerC()I
    .locals 1

    .line 338
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerC:I

    return v0
.end method

.method public getTimerD()I
    .locals 1

    .line 342
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerD:I

    return v0
.end method

.method public getTimerE()I
    .locals 1

    .line 346
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerE:I

    return v0
.end method

.method public getTimerF()I
    .locals 1

    .line 350
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerF:I

    return v0
.end method

.method public getTimerG()I
    .locals 1

    .line 354
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerG:I

    return v0
.end method

.method public getTimerH()I
    .locals 1

    .line 358
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerH:I

    return v0
.end method

.method public getTimerI()I
    .locals 1

    .line 362
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerI:I

    return v0
.end method

.method public getTimerJ()I
    .locals 1

    .line 366
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerJ:I

    return v0
.end method

.method public getTimerK()I
    .locals 1

    .line 370
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerK:I

    return v0
.end method

.method public getTimerTS()I
    .locals 1

    .line 374
    iget v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->timerTS:I

    return v0
.end method

.method public getTranstype()Ljava/lang/String;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->transtype:Ljava/lang/String;

    return-object v0
.end method

.method public getTryReregisterFromKeepalive()Z
    .locals 1

    .line 557
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->tryReregisterFromKeepalive:Z

    return v0
.end method

.method public getUse183OnProgressIncoming()Z
    .locals 1

    .line 498
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->use183OnProgressIncoming:Z

    return v0
.end method

.method public getUsePemHeader()Z
    .locals 1

    .line 470
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->usePemHeader:Z

    return v0
.end method

.method public getUseProvisionalResponse100rel()Z
    .locals 1

    .line 494
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useProvisionalResponse100rel:Z

    return v0
.end method

.method public getUseQ850causeOn480()Z
    .locals 1

    .line 502
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->useQ850causeOn480:Z

    return v0
.end method

.method public getUserAgent()Ljava/lang/String;
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public getisSubscribeReg()Z
    .locals 1

    .line 422
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isSubscribeReg:Z

    return v0
.end method

.method public getpreferredId()Ljava/lang/String;
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->preferredId:Ljava/lang/String;

    return-object v0
.end method

.method public isIsEmergencyProfile()Z
    .locals 1

    .line 214
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isEmergencyProfile:Z

    return v0
.end method

.method public isIsSipOutbound()Z
    .locals 1

    .line 202
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->issipoutbound:Z

    return v0
.end method

.method public isIsipsec()Z
    .locals 1

    .line 218
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isipsec:Z

    return v0
.end method

.method public isServerHeaderEnabled()Z
    .locals 1

    .line 226
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mIsServerHeaderEnabled:Z

    return v0
.end method

.method public isTlsEnabled()Z
    .locals 1

    .line 242
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->isTlsEnabled:Z

    return v0
.end method

.method public isWifiPreConditionEnabled()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mIsWifiPreConditionEnabled:Z

    return v0
.end method

.method public setCallProfile(Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;)V
    .locals 0
    .param p1, "cp"    # Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    .line 310
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->callProfile:Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    .line 311
    return-void
.end method

.method public setCurPani(Ljava/lang/String;)V
    .locals 0
    .param p1, "pani"    # Ljava/lang/String;

    .line 410
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->curPani:Ljava/lang/String;

    .line 411
    return-void
.end method

.method public setImpu(Ljava/lang/String;)V
    .locals 0
    .param p1, "impu"    # Ljava/lang/String;

    .line 186
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->impu:Ljava/lang/String;

    .line 187
    return-void
.end method

.method public setLinkedImpuList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 282
    .local p1, "linkedImpuLists":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->linkedImpuList:Ljava/util/List;

    .line 283
    return-void
.end method

.method public setOwnCapabilities(Lcom/sec/ims/options/Capabilities;)V
    .locals 2
    .param p1, "cap"    # Lcom/sec/ims/options/Capabilities;

    .line 291
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->capabilities:Lcom/sec/ims/options/Capabilities;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 294
    goto :goto_0

    .line 292
    :catch_0
    move-exception v0

    .line 293
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->capabilities:Lcom/sec/ims/options/Capabilities;

    .line 295
    .end local v0    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_0
    return-void
.end method

.method public setPcscfIp(Ljava/lang/String;)V
    .locals 0
    .param p1, "ip"    # Ljava/lang/String;

    .line 262
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->pcscfIp:Ljava/lang/String;

    .line 263
    return-void
.end method

.method public setServiceList(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 278
    .local p1, "svcs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->serviceList:Ljava/util/Set;

    .line 279
    return-void
.end method

.method public shouldUseCompactHeader()Z
    .locals 1

    .line 230
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->mUseCompactHeader:Z

    return v0
.end method
