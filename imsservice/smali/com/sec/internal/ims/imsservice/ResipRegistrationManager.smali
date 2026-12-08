.class public Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
.super Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.source "ResipRegistrationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ResipRegiMgr"

.field private static final SHIP_BUILD:Z


# instance fields
.field private mUaHandler:Landroid/os/Handler;

.field private mUaHandlerThread:Landroid/os/HandlerThread;

.field private final mUaList:Ljava/util/Map;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseSparseArrays"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/UserAgent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 108
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->SHIP_BUILD:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Lcom/sec/internal/ims/imsservice/ServiceModuleManager;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/PdnController;Ljava/util/List;Lcom/sec/internal/ims/util/os/ITelephonyManager;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "serviceModule"    # Lcom/sec/internal/ims/imsservice/ServiceModuleManager;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "simManagers"    # Ljava/util/List;
    .param p6, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 117
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;-><init>(Landroid/os/Looper;Lcom/sec/internal/ims/imsservice/ServiceModuleManager;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/PdnController;Ljava/util/List;Lcom/sec/internal/ims/util/os/ITelephonyManager;)V

    .line 106
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandler:Landroid/os/Handler;

    .line 107
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandlerThread:Landroid/os/HandlerThread;

    .line 110
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    .line 119
    return-void
.end method

.method private configureMedia(Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .locals 8
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 626
    const-string v0, "ResipRegiMgr"

    const-string v1, "configureMedia:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    const-string v0, ""

    .line 631
    .local v0, "filteredHwSupportedCodecs":Ljava/lang/String;
    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_0
    const-string v3, "com.sec.internal.ims.imsservice.handler.secims.ResipMediaHandler"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 632
    .local v3, "resipMediaClass":Ljava/lang/Class;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getHandlerFactory()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    .line 633
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getMediaHandler()Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    move-result-object v4

    .line 634
    .local v4, "mediaObj":Ljava/lang/Object;
    const-string v5, "getHwSupportedVideoCodecs"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v1

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 635
    .local v5, "method":Ljava/lang/reflect/Method;
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoCodec()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v6

    .line 640
    .end local v3    # "resipMediaClass":Ljava/lang/Class;
    .end local v4    # "mediaObj":Ljava/lang/Object;
    .end local v5    # "method":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 638
    :catch_0
    move-exception v3

    .line 639
    .local v3, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v3}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    goto :goto_1

    .line 636
    .end local v3    # "e":Ljava/lang/ReflectiveOperationException;
    :catch_1
    move-exception v3

    .line 637
    .restart local v3    # "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v3}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .end local v3    # "e":Ljava/lang/ReflectiveOperationException;
    goto :goto_0

    .line 642
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->newBuilder()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 643
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioCodec()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 644
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioPortStart()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 645
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrnbbePayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 646
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrnboaPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrOaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 647
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrwbbePayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrWbPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 648
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrwboaPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrWbOaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 649
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmropenPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrOpenPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 650
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getDtmfNbPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setDtmfPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 651
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getDtmfWbPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setDtmfWbPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 652
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrnboaMaxRed()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrOaMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 653
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrnbbeMaxRed()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrBeMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 654
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrwboaMaxRed()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrOaWbMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 655
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrwbbeMaxRed()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrBeWbMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 656
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsMaxRed()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 657
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrnbMode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 658
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAmrwbMode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAmrWbMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 659
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioAS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 660
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioRS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 661
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioRR()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 662
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getPTime()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setPTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 663
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMaxPTime()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setMaxPTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 664
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 665
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoPortStart()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 666
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getFramerate()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setFrameRate(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 667
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getDisplayFormat()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setDisplayFormat(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 668
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getDisplayFormatHevc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setDisplayFormatHevc(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 669
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getPacketizationMode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setPacketizationMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 670
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH265Hd720Payload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH265Hd720PayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 671
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264720pPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264720pPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 672
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264720plPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264720pLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 673
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264VgaPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264VgaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 674
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264VgalPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264VgaLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 675
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264QvgaPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264QvgaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 676
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264QvgalPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264QvgaLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 677
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264CifPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264CifPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 678
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH264CiflPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH264CifLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 679
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getH263QcifPayload()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setH263QcifPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 680
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoAS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 681
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoRS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 682
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoRR()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 683
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTextAS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setTextAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 684
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTextRS()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setTextRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 685
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTextRR()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setTextRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 686
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioAvpf()I

    move-result v4

    if-ne v4, v2, :cond_0

    move v4, v2

    goto :goto_2

    :cond_0
    move v4, v1

    :goto_2
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioAvpf(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 687
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioSrtp()I

    move-result v4

    if-ne v4, v2, :cond_1

    move v4, v2

    goto :goto_3

    :cond_1
    move v4, v1

    :goto_3
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioSrtp(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 688
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoAvpf()I

    move-result v4

    if-ne v4, v2, :cond_2

    move v4, v2

    goto :goto_4

    :cond_2
    move v4, v1

    :goto_4
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoAvpf(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 689
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoSrtp()I

    move-result v4

    if-ne v4, v2, :cond_3

    move v4, v2

    goto :goto_5

    :cond_3
    move v4, v1

    :goto_5
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoSrtp(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 690
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isSupportVideoCapabilities()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoCapabilities(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 691
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getRTPTimeout()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setRtpTimeout(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 692
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getRTCPTimeout()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setRtcpTimeout(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 693
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getIgnoreRtcpTimeoutOnHoldCall()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setIgnoreRtcpTimeoutOnHoldCall(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 694
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEnableRtcpOnActiveCall()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEnableRtcpOnActiveCall(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 695
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEnableAvSync()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEnableAvSync(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 696
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEnableScr()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEnableScr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 697
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getAudioRtcpXr()I

    move-result v4

    if-ne v4, v2, :cond_4

    move v4, v2

    goto :goto_6

    :cond_4
    move v4, v1

    :goto_6
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setAudioRtcpXr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 698
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getVideoRtcpXr()I

    move-result v4

    if-ne v4, v2, :cond_5

    move v4, v2

    goto :goto_7

    :cond_5
    move v4, v1

    :goto_7
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setVideoRtcpXr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 699
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getDtmfMode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setDtmfMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v3

    .line 700
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEnableEvsCodec()I

    move-result v4

    if-ne v4, v2, :cond_6

    move v1, v2

    :cond_6
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEnableEvsCodec(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 701
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsDiscontinuousTransmission()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsDiscontinuousTransmission(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 702
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsDtxRecv()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsDtxRecv(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 703
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsHeaderFull()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsHeaderFull(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 704
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsModeSwitch()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsModeSwitch(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 705
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsChannelSend()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsChannelSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 706
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsChannelRecv()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsChannelRecv(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 707
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsChannelAwareReceive()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsChannelAwareReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 708
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsCodecModeRequest()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsCodecModeRequest(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 709
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBitRateSend()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBitRateSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 710
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBitRateReceive()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBitRateReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 711
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBandwidthSend()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBandwidthSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 712
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBandwidthReceive()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBandwidthReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 713
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsPayload()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsPayload(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 714
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvs2ndPayload()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvs2ndPayload(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 715
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsDefaultBandwidth()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsDefaultBandwidth(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 716
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsDefaultBitrate()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsDefaultBitrate(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 717
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsPayloadExt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsPayloadExt(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 718
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBitRateSendExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBitRateSendExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 719
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBitRateReceiveExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBitRateReceiveExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 720
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBandwidthSendExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBandwidthSendExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 721
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsBandwidthReceiveExt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsBandwidthReceiveExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 722
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getEvsLimitedCodec()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->setEvsLimitedCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    move-result-object v1

    .line 724
    .local v1, "builder":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->build()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    move-result-object v2

    return-object v2
.end method

.method private configureRCS(Lcom/sec/internal/ims/imsservice/RegisterTask;ZI)V
    .locals 16
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "requestregi"    # Z
    .param p3, "phoneId"    # I

    .line 1448
    move/from16 v0, p2

    move/from16 v13, p3

    const-string v1, "ResipRegiMgr"

    const-string v2, "configureRCS:"

    invoke-static {v1, v13, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1449
    move-object/from16 v14, p0

    iget-object v1, v14, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRcsPolicyManager:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v13}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->configureRcs(Lcom/sec/ims/settings/ImsProfile;ZI)Landroid/os/Bundle;

    move-result-object v15

    .line 1451
    .local v15, "bundle":Landroid/os/Bundle;
    if-nez v0, :cond_0

    .line 1452
    const-string/jumbo v1, "suspenduser"

    invoke-virtual {v15, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1453
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v2

    invoke-virtual {v15, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v13, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configRCSOff(ILjava/lang/String;)V

    goto :goto_0

    .line 1456
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v1

    .line 1457
    const-string v2, "ftchunksize"

    invoke-virtual {v15, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v2, "ishchunksize"

    invoke-virtual {v15, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1458
    const-string v2, ""

    const-string v5, "confUri"

    invoke-virtual {v15, v5, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "isMsrpCema"

    invoke-virtual {v15, v6}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    .line 1459
    const-string v7, "downloadsPath"

    invoke-virtual {v15, v7, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "isConfSubscribeEnabled"

    invoke-virtual {v15, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 1460
    const-string v9, "exploderUri"

    invoke-virtual {v15, v9, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v2, "pagerModeLimit"

    invoke-virtual {v15, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 1461
    const-string/jumbo v2, "useMsrpDiscardPort"

    invoke-virtual {v15, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    const-string v2, "isAggrImdnSupported"

    invoke-virtual {v15, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v12

    .line 1456
    move/from16 v2, p3

    invoke-virtual/range {v1 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configRCS(IIILjava/lang/String;ZLjava/lang/String;ZLjava/lang/String;IZZ)V

    .line 1463
    :cond_1
    :goto_0
    return-void
.end method

.method private configureSameOperatorOnTls(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 10
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "builder"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .param p3, "pdn"    # I
    .param p4, "transport"    # Ljava/lang/String;
    .param p5, "phoneId"    # I

    .line 580
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    .line 581
    .local v0, "isSupportDualRcs":Z
    const/4 v1, -0x1

    .line 582
    .local v1, "otherSlotIndex":I
    const/4 v2, 0x0

    .line 583
    .local v2, "otherSlotProfile":Lcom/sec/ims/settings/ImsProfile;
    const-string v3, ""

    .line 584
    .local v3, "otherSlotTransport":Ljava/lang/String;
    const/4 v4, 0x0

    .line 585
    .local v4, "isSameRcsOperator":Z
    const/4 v5, 0x0

    .line 587
    .local v5, "isBothTransportsOnTls":Z
    const/4 v6, 0x0

    const-string v7, "ResipRegiMgr"

    if-nez v0, :cond_0

    .line 588
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "configureSameOpOnTls: isSupportDualRcs = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    invoke-virtual {p2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 590
    return-object p2

    .line 593
    :cond_0
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x2

    if-lt v8, v9, :cond_7

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_2

    .line 600
    :cond_1
    sget v8, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne p5, v8, :cond_2

    sget v8, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    goto :goto_0

    :cond_2
    sget v8, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    :goto_0
    move v1, v8

    .line 602
    sget-object v8, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->RCS:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-virtual {p0, v1, v8}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 604
    if-eqz v2, :cond_3

    .line 605
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRcsPolicyManager:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-virtual {v8, p3, v2, v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsTransport(ILcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v3

    .line 607
    :cond_3
    const-string/jumbo v8, "tls"

    invoke-virtual {v8, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    .line 614
    :cond_4
    invoke-static {p1, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isSameRcsOperator(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v4

    .line 615
    if-nez v4, :cond_5

    .line 616
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "configureSameOpOnTls: isSameRcsOperator = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    invoke-virtual {p2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 618
    return-object p2

    .line 621
    :cond_5
    const/4 v6, 0x1

    invoke-virtual {p2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 622
    return-object p2

    .line 608
    :cond_6
    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "configureSameOpOnTls: transport = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", otherSlotTransport = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    invoke-virtual {p2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 611
    return-object p2

    .line 594
    :cond_7
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "configureSameOpOnTls: mSimManagers.size = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    .line 595
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", isRcsOnly = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 594
    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    invoke-virtual {p2, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSameOperatorOnTls(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 597
    return-object p2
.end method

.method private configureTimer(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .locals 4
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "builder"    # Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 549
    const/16 v0, 0x7d00

    .line 550
    .local v0, "timerTS":I
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 551
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    .line 553
    const/16 v0, 0x3e8

    goto :goto_0

    .line 554
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    .line 556
    const v0, 0x30d40

    .line 558
    :cond_1
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "timerTS=%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipRegiMgr"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimer1()I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimer1(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 560
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimer2()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimer2(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 561
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimer4()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimer4(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 562
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerA()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerA(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 563
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerB()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerB(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 564
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerD()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerD(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 565
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerC()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerC(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 566
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerE()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerE(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 567
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerF()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerF(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 568
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerG()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerG(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 569
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerH()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerH(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 570
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerI()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerI(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 571
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerJ()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerJ(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 572
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getTimerK()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerK(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v2

    .line 573
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTimerTS(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 575
    return-object p2
.end method

.method private createUserAgent(Lcom/sec/ims/settings/ImsProfile;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;ILjava/lang/String;ZLandroid/net/Network;Ljava/lang/String;ILcom/sec/internal/ims/imsservice/RcsRegistration$Builder;I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 63
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "hostname"    # Ljava/lang/String;
    .param p3, "pcscf"    # Ljava/lang/String;
    .param p5, "pdn"    # I
    .param p6, "impu"    # Ljava/lang/String;
    .param p7, "ipsecAllow"    # Z
    .param p8, "network"    # Landroid/net/Network;
    .param p9, "iface"    # Ljava/lang/String;
    .param p10, "rat"    # I
    .param p11, "rcsRegistrationBuilder"    # Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
    .param p12, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/settings/ImsProfile;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "Z",
            "Landroid/net/Network;",
            "Ljava/lang/String;",
            "I",
            "Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;",
            "I)",
            "Lcom/sec/internal/ims/imsservice/UserAgent;"
        }
    .end annotation

    .line 730
    .local p4, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p9

    move/from16 v14, p12

    const/4 v15, 0x0

    const-string v5, "ResipRegiMgr"

    if-nez v13, :cond_0

    .line 731
    const-string v0, "createUserAgent: iface is null"

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 732
    return-object v15

    .line 735
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTransportName()Ljava/lang/String;

    move-result-object v16

    .line 736
    .local v16, "transport":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v4

    .line 738
    .local v4, "isEmergency":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getUsePrecondition()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move v1, v0

    .line 739
    .local v1, "isPrecondEnabled":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPrecondtionInitialSendrecv()Z

    move-result v0

    .line 740
    .local v0, "isPrecondInitialSendrecv":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSessionExpire()I

    move-result v15

    .line 741
    .local v15, "sessionExpires":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMinSe()I

    move-result v3

    .line 742
    .local v3, "minSe":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSessionRefresher()Ljava/lang/String;

    move-result-object v9

    .line 743
    .local v9, "sessionRefresher":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRegExpire()I

    move-result v8

    .line 744
    .local v8, "regExpires":I
    move-object/from16 v19, v9

    .end local v9    # "sessionRefresher":Ljava/lang/String;
    .local v19, "sessionRefresher":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMssSize()I

    move-result v9

    .line 745
    .local v9, "mssPacketSize":I
    move/from16 v20, v9

    .end local v9    # "mssPacketSize":I
    .local v20, "mssPacketSize":I
    invoke-virtual {v6, v11}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPdnName(I)Ljava/lang/String;

    move-result-object v9

    .line 746
    .local v9, "pdnName":Ljava/lang/String;
    move/from16 v21, v8

    .end local v8    # "regExpires":I
    .local v21, "regExpires":I
    invoke-virtual {v6, v14, v7}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUuid(ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    .line 747
    .local v8, "uuid":Ljava/lang/String;
    move/from16 v22, v15

    .end local v15    # "sessionExpires":I
    .local v22, "sessionExpires":I
    invoke-virtual {v6, v14, v11, v7}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getInstanceId(IILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v15

    .line 749
    .local v15, "instanceId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v23

    move-object/from16 v24, v15

    .end local v15    # "instanceId":Ljava/lang/String;
    .local v24, "instanceId":Ljava/lang/String;
    invoke-virtual/range {v23 .. v23}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    .line 750
    .local v15, "isGcfConfigEnable":Z
    move/from16 v23, v15

    .end local v15    # "isGcfConfigEnable":Z
    .local v23, "isGcfConfigEnable":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSipMobility()I

    move-result v15

    .line 751
    .local v15, "sipMobility":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isEnableGruu()I

    move-result v25

    if-eqz v25, :cond_2

    const/16 v25, 0x1

    goto :goto_1

    :cond_2
    const/16 v25, 0x0

    :goto_1
    move/from16 v26, v25

    .line 752
    .local v26, "isEnableGruu":Z
    move/from16 v25, v15

    .end local v15    # "sipMobility":I
    .local v25, "sipMobility":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isEnableSessionId()Z

    move-result v15

    .line 753
    .local v15, "isEnableSessionId":Z
    move/from16 v27, v15

    .end local v15    # "isEnableSessionId":Z
    .local v27, "isEnableSessionId":Z
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getAudioEngineType()I

    move-result v15

    .line 754
    .local v15, "audioEngineType":I
    const/16 v28, 0x0

    .line 755
    .local v28, "isNsdsServiceEnabled":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSubscribeForReg()I

    move-result v29

    if-eqz v29, :cond_3

    const/16 v29, 0x1

    goto :goto_2

    :cond_3
    const/16 v29, 0x0

    :goto_2
    move/from16 v30, v29

    .line 756
    .local v30, "isSubscribeReg":Z
    move/from16 v29, v15

    .end local v15    # "audioEngineType":I
    .local v29, "audioEngineType":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v15

    .line 757
    .local v15, "ttyType":I
    const-string/jumbo v2, "support_upgrade_precondition"

    invoke-virtual {v7, v2}, Lcom/sec/ims/settings/ImsProfile;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 758
    .local v2, "isSupportUpgradePrecondition":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSimMobility()Z

    move-result v32

    .line 759
    .local v32, "isSimMobility":Z
    move/from16 v33, v0

    .end local v0    # "isPrecondInitialSendrecv":Z
    .local v33, "isPrecondInitialSendrecv":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v34, v1

    .end local v1    # "isPrecondEnabled":Z
    .local v34, "isPrecondEnabled":Z
    const-string v1, "isSupportUpgradePrecondition "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 761
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mJanskyClient:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    if-eqz v0, :cond_4

    .line 762
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mJanskyClient:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->isNsdsServiceEnabled()Z

    move-result v28

    move/from16 v1, v28

    goto :goto_3

    .line 761
    :cond_4
    move/from16 v1, v28

    .line 765
    .end local v28    # "isNsdsServiceEnabled":Z
    .local v1, "isNsdsServiceEnabled":Z
    :goto_3
    invoke-virtual {v6, v7, v10, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getOwnCapabilities(Lcom/sec/ims/settings/ImsProfile;Ljava/util/Collection;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 768
    .local v0, "ownCap":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_6

    .line 769
    move/from16 v28, v1

    .end local v1    # "isNsdsServiceEnabled":Z
    .restart local v28    # "isNsdsServiceEnabled":Z
    const-string v1, "mmtel-video"

    invoke-interface {v10, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 770
    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL_VIDEO:Ljava/lang/String;

    move/from16 v35, v2

    .end local v2    # "isSupportUpgradePrecondition":Z
    .local v35, "isSupportUpgradePrecondition":Z
    invoke-static {v1}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 771
    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 772
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v2, "createUserAgent: add mmtel, mmtel-video to Capabilities for E-REGI"

    invoke-virtual {v1, v14, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    goto :goto_4

    .line 775
    .end local v35    # "isSupportUpgradePrecondition":Z
    .restart local v2    # "isSupportUpgradePrecondition":Z
    :cond_5
    move/from16 v35, v2

    .end local v2    # "isSupportUpgradePrecondition":Z
    .restart local v35    # "isSupportUpgradePrecondition":Z
    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 776
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v2, "createUserAgent: add mmtel to Capabilities for E-REGI"

    invoke-virtual {v1, v14, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    goto :goto_4

    .line 768
    .end local v28    # "isNsdsServiceEnabled":Z
    .end local v35    # "isSupportUpgradePrecondition":Z
    .restart local v1    # "isNsdsServiceEnabled":Z
    .restart local v2    # "isSupportUpgradePrecondition":Z
    :cond_6
    move/from16 v28, v1

    move/from16 v35, v2

    .line 781
    .end local v1    # "isNsdsServiceEnabled":Z
    .end local v2    # "isSupportUpgradePrecondition":Z
    .restart local v28    # "isNsdsServiceEnabled":Z
    .restart local v35    # "isSupportUpgradePrecondition":Z
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createUserAgent: ownCap= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 783
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v1

    move-object/from16 v36, v0

    .end local v0    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .local v36, "ownCap":Lcom/sec/ims/options/Capabilities;
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    move/from16 v38, v3

    move/from16 v37, v4

    .end local v3    # "minSe":I
    .end local v4    # "isEmergency":Z
    .local v37, "isEmergency":Z
    .local v38, "minSe":I
    int-to-long v3, v0

    cmp-long v0, v1, v3

    if-nez v0, :cond_8

    .line 784
    invoke-interface/range {p4 .. p4}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_7

    const-string/jumbo v0, "smsip"

    invoke-interface {v10, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 785
    const-string v0, "createUserAgent: empty capabilities. smsip only registration"

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_5

    .line 788
    :cond_7
    const-string v0, "createUserAgent: empty capabilities. fail to create"

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 790
    const/4 v0, 0x0

    return-object v0

    .line 783
    :cond_8
    const/4 v0, 0x0

    const/4 v3, 0x1

    .line 794
    :goto_5
    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 795
    .local v18, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v18, :cond_9

    .line 796
    return-object v0

    .line 799
    :cond_9
    new-instance v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    iget-object v2, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandler:Landroid/os/Handler;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v42

    iget-object v4, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v3, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    move-object/from16 v39, v0

    move-object/from16 v40, v1

    move-object/from16 v41, v2

    move-object/from16 v43, v4

    move-object/from16 v44, v3

    move-object/from16 v45, v18

    invoke-direct/range {v39 .. v45}, Lcom/sec/internal/ims/imsservice/UserAgent;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/imsservice/ISimManager;)V

    move-object v4, v0

    .line 802
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createUserAgent: pdn "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") services "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 803
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 802
    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 804
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createUserAgent: uuid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 806
    invoke-virtual/range {p8 .. p8}, Landroid/net/Network;->getNetworkHandle()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 807
    .local v3, "netId":Ljava/lang/Long;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createUserAgent: profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " iface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " NetId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 809
    if-nez v3, :cond_a

    .line 810
    const-string v0, "netId is null"

    invoke-static {v5, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 811
    const/4 v0, 0x0

    return-object v0

    .line 814
    :cond_a
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRegistrationAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 815
    .local v0, "regiAlgo":Ljava/lang/String;
    if-nez v0, :cond_b

    .line 816
    const-string v0, "md5"

    move-object v2, v0

    goto :goto_6

    .line 815
    :cond_b
    move-object v2, v0

    .line 819
    .end local v0    # "regiAlgo":Ljava/lang/String;
    .local v2, "regiAlgo":Ljava/lang/String;
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getAuthAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 820
    .local v0, "authAlgo":Ljava/lang/String;
    if-nez v0, :cond_c

    .line 821
    const-string v0, "both"

    move-object v1, v0

    goto :goto_7

    .line 820
    :cond_c
    move-object v1, v0

    .line 823
    .end local v0    # "authAlgo":Ljava/lang/String;
    .local v1, "authAlgo":Ljava/lang/String;
    :goto_7
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getEncAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 824
    .local v0, "encAlgo":Ljava/lang/String;
    if-nez v0, :cond_d

    .line 825
    const-string v0, "all"

    .line 830
    :cond_d
    move-object/from16 v39, v0

    .end local v0    # "encAlgo":Ljava/lang/String;
    .local v39, "encAlgo":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSipUserAgent()Ljava/lang/String;

    move-result-object v0

    .line 831
    .local v0, "sipUserAgent":Ljava/lang/String;
    invoke-virtual {v6, v7, v0, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->buildUserAgentString(Lcom/sec/ims/settings/ImsProfile;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 833
    const/16 v40, 0x0

    .line 834
    .local v40, "needAutoConf":I
    const/16 v41, 0x0

    .line 835
    .local v41, "serviceSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v42, v0

    .end local v0    # "sipUserAgent":Ljava/lang/String;
    .local v42, "sipUserAgent":Ljava/lang/String;
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-static {v0, v14, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v0

    .line 836
    .local v0, "rcsProfile":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v43

    .line 837
    .local v43, "password":Ljava/lang/String;
    const/16 v44, 0x0

    .line 838
    .local v44, "realm":Ljava/lang/String;
    const-string v45, "CPM"

    .line 839
    .local v45, "imMsgTech":Ljava/lang/String;
    const-string v47, ""

    .line 840
    .local v47, "msrpTransType":Ljava/lang/String;
    const/16 v48, 0x0

    .line 841
    .local v48, "useKeepAlive":Z
    invoke-interface/range {v18 .. v18}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    .line 842
    .local v11, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v49, Landroid/os/Bundle;

    invoke-direct/range {v49 .. v49}, Landroid/os/Bundle;-><init>()V

    .line 844
    .local v49, "rcsbundle":Landroid/os/Bundle;
    move-object/from16 v50, v8

    .end local v8    # "uuid":Ljava/lang/String;
    .local v50, "uuid":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getAllServiceSetFromAllNetwork()Ljava/util/Set;

    move-result-object v8

    .line 845
    .end local v41    # "serviceSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v8, "serviceSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {v6, v8}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->isAutoConfigNeeded(Ljava/util/Set;)Z

    move-result v41

    if-eqz v41, :cond_e

    .line 846
    const/16 v40, 0x1

    .line 849
    :cond_e
    if-nez v40, :cond_f

    .line 850
    move-object/from16 v41, v0

    .end local v0    # "rcsProfile":Ljava/lang/String;
    .local v41, "rcsProfile":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v0

    .line 851
    .end local v43    # "password":Ljava/lang/String;
    .local v0, "password":Ljava/lang/String;
    move-object/from16 v51, v1

    .end local v1    # "authAlgo":Ljava/lang/String;
    .local v51, "authAlgo":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v52, v2

    .end local v2    # "regiAlgo":Ljava/lang/String;
    .local v52, "regiAlgo":Ljava/lang/String;
    const-string v2, "createUserAgent: AUTOCONFIG_NOT_NEEDED password="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    move-object/from16 v61, v4

    move/from16 v55, v28

    move/from16 v57, v33

    move/from16 v54, v34

    move/from16 v58, v35

    move/from16 v60, v38

    move-object/from16 v53, v41

    move-object/from16 v2, v47

    move/from16 v1, v48

    move-object/from16 v56, v51

    move-object/from16 v59, v52

    move-object v4, v0

    move-object/from16 v28, v3

    move-object/from16 v33, v8

    move-object/from16 v34, v11

    move/from16 v8, v37

    move-object/from16 v3, v45

    move-object v11, v5

    move-object/from16 v5, v16

    move-object/from16 v16, v49

    goto/16 :goto_8

    .line 854
    .end local v41    # "rcsProfile":Ljava/lang/String;
    .end local v51    # "authAlgo":Ljava/lang/String;
    .end local v52    # "regiAlgo":Ljava/lang/String;
    .local v0, "rcsProfile":Ljava/lang/String;
    .restart local v1    # "authAlgo":Ljava/lang/String;
    .restart local v2    # "regiAlgo":Ljava/lang/String;
    .restart local v43    # "password":Ljava/lang/String;
    :cond_f
    move-object/from16 v41, v0

    move-object/from16 v51, v1

    move-object/from16 v52, v2

    .end local v0    # "rcsProfile":Ljava/lang/String;
    .end local v1    # "authAlgo":Ljava/lang/String;
    .end local v2    # "regiAlgo":Ljava/lang/String;
    .restart local v41    # "rcsProfile":Ljava/lang/String;
    .restart local v51    # "authAlgo":Ljava/lang/String;
    .restart local v52    # "regiAlgo":Ljava/lang/String;
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRcsPolicyManager:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    move/from16 v2, v33

    move-object/from16 v1, v36

    move-object/from16 v53, v41

    move-object/from16 v33, v8

    move-object/from16 v8, v39

    .end local v36    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .end local v39    # "encAlgo":Ljava/lang/String;
    .end local v41    # "rcsProfile":Ljava/lang/String;
    .local v1, "ownCap":Lcom/sec/ims/options/Capabilities;
    .local v2, "isPrecondInitialSendrecv":Z
    .local v8, "encAlgo":Ljava/lang/String;
    .local v33, "serviceSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v53, "rcsProfile":Ljava/lang/String;
    move/from16 v55, v28

    move/from16 v54, v34

    move-object/from16 v56, v51

    move-object v8, v1

    .end local v1    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .end local v28    # "isNsdsServiceEnabled":Z
    .end local v34    # "isPrecondEnabled":Z
    .end local v51    # "authAlgo":Ljava/lang/String;
    .local v8, "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v39    # "encAlgo":Ljava/lang/String;
    .local v54, "isPrecondEnabled":Z
    .local v55, "isNsdsServiceEnabled":Z
    .local v56, "authAlgo":Ljava/lang/String;
    move-object/from16 v1, p1

    move/from16 v57, v2

    move-object/from16 v36, v8

    move/from16 v58, v35

    move-object/from16 v59, v52

    const/4 v8, 0x0

    .end local v2    # "isPrecondInitialSendrecv":Z
    .end local v8    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .end local v35    # "isSupportUpgradePrecondition":Z
    .end local v52    # "regiAlgo":Ljava/lang/String;
    .restart local v36    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .local v57, "isPrecondInitialSendrecv":Z
    .local v58, "isSupportUpgradePrecondition":Z
    .local v59, "regiAlgo":Ljava/lang/String;
    move-object v2, v11

    move-object/from16 v28, v3

    move/from16 v60, v38

    .end local v3    # "netId":Ljava/lang/Long;
    .end local v38    # "minSe":I
    .local v28, "netId":Ljava/lang/Long;
    .local v60, "minSe":I
    move/from16 v3, p5

    move-object/from16 v61, v4

    move/from16 v8, v37

    .end local v4    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v37    # "isEmergency":Z
    .local v8, "isEmergency":Z
    .local v61, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    move/from16 v4, p12

    move-object/from16 v34, v11

    move-object v11, v5

    .end local v11    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v34, "mno":Lcom/sec/internal/ims/util/Mno;
    move-object/from16 v5, p11

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsConfigForUserAgent(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/util/Mno;IILcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)Landroid/os/Bundle;

    move-result-object v0

    .line 855
    .end local v49    # "rcsbundle":Landroid/os/Bundle;
    .local v0, "rcsbundle":Landroid/os/Bundle;
    const-string/jumbo v1, "password"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 856
    .end local v43    # "password":Ljava/lang/String;
    .local v1, "password":Ljava/lang/String;
    const-string/jumbo v2, "realm"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v44

    .line 857
    const-string v2, "imMsgTech"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 858
    .end local v45    # "imMsgTech":Ljava/lang/String;
    .local v2, "imMsgTech":Ljava/lang/String;
    const-string v3, "msrpTransType"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 859
    .end local v47    # "msrpTransType":Ljava/lang/String;
    .local v3, "msrpTransType":Ljava/lang/String;
    const-string/jumbo v4, "transport"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 860
    .end local v16    # "transport":Ljava/lang/String;
    .local v4, "transport":Ljava/lang/String;
    const-string/jumbo v5, "useKeepAlive"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v48

    .line 861
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "rcsbundle":Landroid/os/Bundle;
    .local v16, "rcsbundle":Landroid/os/Bundle;
    const-string v0, "getRcsConfigForUserAgent - password : "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", imMsgTech : "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", msrpTransType : "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    move-object v5, v4

    move-object v4, v1

    move/from16 v1, v48

    move-object/from16 v62, v3

    move-object v3, v2

    move-object/from16 v2, v62

    .line 868
    .end local v48    # "useKeepAlive":Z
    .local v1, "useKeepAlive":Z
    .local v2, "msrpTransType":Ljava/lang/String;
    .local v3, "imMsgTech":Ljava/lang/String;
    .local v4, "password":Ljava/lang/String;
    .local v5, "transport":Ljava/lang/String;
    :goto_8
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 869
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-static {v0, v7, v14}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 870
    .local v0, "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    invoke-direct {v6, v0, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureMedia(Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    move-result-object v35

    .line 871
    .local v35, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    move-object/from16 v37, v0

    .end local v0    # "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    .local v37, "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    const-string v0, "createUserAgent: imsDmProfile from DmProfileLoader"

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 872
    .end local v37    # "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    move-object/from16 v0, v35

    goto :goto_9

    .line 873
    .end local v35    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    :cond_10
    invoke-direct {v6, v7, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureMedia(Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    move-result-object v35

    move-object/from16 v0, v35

    .line 876
    .local v0, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    :goto_9
    move-object/from16 v35, v2

    .end local v2    # "msrpTransType":Ljava/lang/String;
    .local v35, "msrpTransType":Ljava/lang/String;
    const-string v2, "is_server_header_enabled"

    if-eqz v8, :cond_11

    invoke-interface/range {v18 .. v18}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v37

    if-eqz v37, :cond_11

    .line 877
    move/from16 v37, v1

    .end local v1    # "useKeepAlive":Z
    .local v37, "useKeepAlive":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->newBuilder()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v1

    .line 878
    move-object/from16 v38, v0

    .end local v0    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .local v38, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    const-string v0, ""

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setImpi(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v1

    .line 879
    move-object/from16 v41, v3

    .end local v3    # "imMsgTech":Ljava/lang/String;
    .local v41, "imMsgTech":Ljava/lang/String;
    const-string/jumbo v3, "sip:anonymous@anonymous.invalid"

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setImpu(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v1

    .line 880
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPreferredId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v1

    .line 881
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setDomain(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v1

    .line 882
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPassword(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 883
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsIpSec(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 884
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isWifiPreConditionEnabled()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setWifiPreConditionEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 885
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->shouldUseCompactHeader()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUseCompactHeader(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 886
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setEmergencyProfile(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    iget-object v3, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    .line 889
    invoke-static {v3, v14, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v2

    .line 887
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsServerHeaderEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v2, v44

    .local v0, "builder":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    goto/16 :goto_e

    .line 876
    .end local v37    # "useKeepAlive":Z
    .end local v38    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .end local v41    # "imMsgTech":Ljava/lang/String;
    .local v0, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .restart local v1    # "useKeepAlive":Z
    .restart local v3    # "imMsgTech":Ljava/lang/String;
    :cond_11
    move-object/from16 v38, v0

    move/from16 v37, v1

    move-object/from16 v41, v3

    .line 891
    .end local v0    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .end local v1    # "useKeepAlive":Z
    .end local v3    # "imMsgTech":Ljava/lang/String;
    .restart local v37    # "useKeepAlive":Z
    .restart local v38    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .restart local v41    # "imMsgTech":Ljava/lang/String;
    invoke-virtual {v6, v7, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPrivateUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v0

    .line 892
    .local v0, "impi":Ljava/lang/String;
    invoke-virtual {v6, v7, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getHomeNetworkDomain(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v1

    .line 894
    .local v1, "domain":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v43, "null"

    const-string v45, "empty"

    if-eqz v3, :cond_13

    .line 895
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createUserAgent: impi is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
    if-nez v0, :cond_12

    move-object/from16 v3, v43

    goto :goto_a

    :cond_12
    move-object/from16 v3, v45

    :goto_a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 895
    invoke-static {v11, v14, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 897
    const/4 v2, 0x0

    return-object v2

    .line 899
    :cond_13
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 900
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createUserAgent: domain is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 901
    if-nez v1, :cond_14

    move-object/from16 v3, v43

    goto :goto_b

    :cond_14
    move-object/from16 v3, v45

    :goto_b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 900
    invoke-static {v11, v14, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 902
    const/4 v2, 0x0

    return-object v2

    .line 905
    :cond_15
    invoke-static/range {v44 .. v44}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 906
    move-object v3, v1

    move-object/from16 v44, v3

    .line 909
    :cond_16
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 910
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    move-object/from16 v43, v0

    .end local v0    # "impi":Ljava/lang/String;
    .local v43, "impi":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v0, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->STARHUB:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_19

    .line 911
    :cond_17
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-static {v0, v14}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getUserName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .end local v43    # "impi":Ljava/lang/String;
    .restart local v0    # "impi":Ljava/lang/String;
    goto :goto_c

    .line 909
    :cond_18
    move-object/from16 v43, v0

    .line 914
    .end local v0    # "impi":Ljava/lang/String;
    .restart local v43    # "impi":Ljava/lang/String;
    :cond_19
    move-object/from16 v0, v43

    .end local v43    # "impi":Ljava/lang/String;
    .restart local v0    # "impi":Ljava/lang/String;
    :goto_c
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->newBuilder()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 915
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setImpi(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 916
    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setImpu(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 917
    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPreferredId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 918
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setDomain(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 919
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPassword(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v3

    .line 920
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isIpSecEnabled()Z

    move-result v43

    if-eqz v43, :cond_1a

    if-eqz p7, :cond_1a

    move-object/from16 v43, v0

    const/4 v0, 0x1

    goto :goto_d

    :cond_1a
    move-object/from16 v43, v0

    const/4 v0, 0x0

    .end local v0    # "impi":Ljava/lang/String;
    .restart local v43    # "impi":Ljava/lang/String;
    :goto_d
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsIpSec(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 921
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isWifiPreConditionEnabled()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setWifiPreConditionEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 922
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->shouldUseCompactHeader()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUseCompactHeader(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 923
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setEmergencyProfile(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    iget-object v3, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    .line 926
    move-object/from16 v45, v1

    const/4 v1, 0x0

    .end local v1    # "domain":Ljava/lang/String;
    .local v45, "domain":Ljava/lang/String;
    invoke-static {v3, v14, v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v2

    .line 924
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsServerHeaderEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move-object v3, v0

    move-object/from16 v2, v44

    .line 928
    .end local v43    # "impi":Ljava/lang/String;
    .end local v44    # "realm":Ljava/lang/String;
    .end local v45    # "domain":Ljava/lang/String;
    .local v2, "realm":Ljava/lang/String;
    .local v3, "builder":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    :goto_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "###set profile id, id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 930
    move v0, v15

    .line 931
    .local v0, "textMode":I
    const/4 v1, 0x4

    if-ne v15, v1, :cond_1c

    .line 932
    invoke-static/range {p12 .. p12}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRTTMode()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 933
    const/4 v0, 0x3

    goto :goto_f

    .line 935
    :cond_1b
    const/4 v0, 0x2

    .line 938
    :goto_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v43, v4

    .end local v4    # "password":Ljava/lang/String;
    .local v43, "password":Ljava/lang/String;
    const-string v4, "TTY Type "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " convert to TextMode "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    move v4, v0

    goto :goto_10

    .line 931
    .end local v43    # "password":Ljava/lang/String;
    .restart local v4    # "password":Ljava/lang/String;
    :cond_1c
    move-object/from16 v43, v4

    .end local v4    # "password":Ljava/lang/String;
    .restart local v43    # "password":Ljava/lang/String;
    move v4, v0

    .line 941
    .end local v0    # "textMode":I
    .local v4, "textMode":I
    :goto_10
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    .line 942
    const-string/jumbo v1, "srvcc_version"

    move/from16 v44, v8

    const/4 v8, 0x0

    .end local v8    # "isEmergency":Z
    .local v44, "isEmergency":Z
    invoke-static {v0, v14, v1, v8}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v8

    .line 944
    .local v8, "srvccVersion":I
    invoke-virtual {v3, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIface(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setProfileId(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-virtual {v0, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setNetId(J)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPdn(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 945
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setServiceList(Ljava/util/Set;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 946
    move-object/from16 v12, v36

    .end local v36    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .local v12, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setOwnCapabilities(Lcom/sec/ims/options/Capabilities;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setQparam(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    iget-object v1, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    .line 948
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRemoteUriType()Ljava/lang/String;

    move-result-object v13

    .line 949
    move-object/from16 v31, v9

    .end local v9    # "pdnName":Ljava/lang/String;
    .local v31, "pdnName":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v9

    .line 947
    invoke-static {v1, v13, v9, v14}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getNetworkUriType(Landroid/content/Context;Ljava/lang/String;ZI)Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRemoteUriType(Lcom/sec/ims/util/ImsUri$UriType;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 950
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTransportType(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSipPort()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPcscfPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 951
    move-object/from16 v9, v59

    .end local v59    # "regiAlgo":Ljava/lang/String;
    .local v9, "regiAlgo":Ljava/lang/String;
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRegiAlgorithm(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move-object/from16 v13, v56

    .end local v56    # "authAlgo":Ljava/lang/String;
    .local v13, "authAlgo":Ljava/lang/String;
    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setAuthAlg(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move-object/from16 v1, v39

    .end local v39    # "encAlgo":Ljava/lang/String;
    .local v1, "encAlgo":Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setEncrAlg(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 952
    move/from16 v9, v54

    .end local v54    # "isPrecondEnabled":Z
    .local v9, "isPrecondEnabled":Z
    .restart local v59    # "regiAlgo":Ljava/lang/String;
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPrecondEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 953
    move/from16 v9, v57

    .end local v57    # "isPrecondInitialSendrecv":Z
    .local v9, "isPrecondInitialSendrecv":Z
    .restart local v54    # "isPrecondEnabled":Z
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPrecondInitialSendrecv(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 954
    move/from16 v9, v22

    .end local v22    # "sessionExpires":I
    .local v9, "sessionExpires":I
    .restart local v57    # "isPrecondInitialSendrecv":Z
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSessionExpires(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move/from16 v1, v21

    .end local v21    # "regExpires":I
    .local v1, "regExpires":I
    .restart local v39    # "encAlgo":Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRegExpires(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 955
    move/from16 v9, v60

    .end local v60    # "minSe":I
    .local v9, "minSe":I
    .restart local v22    # "sessionExpires":I
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMinSe(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 956
    move-object/from16 v9, v42

    .end local v42    # "sipUserAgent":Ljava/lang/String;
    .local v9, "sipUserAgent":Ljava/lang/String;
    .restart local v60    # "minSe":I
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .end local v1    # "regExpires":I
    .restart local v21    # "regExpires":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setDisplayName(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 957
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRealm(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    move-object/from16 v1, v41

    .end local v41    # "imMsgTech":Ljava/lang/String;
    .local v1, "imMsgTech":Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setImMsgTech(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 958
    nop

    .end local v1    # "imMsgTech":Ljava/lang/String;
    .restart local v41    # "imMsgTech":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRingbackTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRingbackTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 959
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRingingTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRingingTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 960
    move-object/from16 v1, v38

    .end local v38    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .local v1, "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setCallProfile(Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 961
    nop

    .end local v1    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .restart local v38    # "cp":Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsSoftphoneEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 962
    invoke-static/range {p12 .. p12}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsCdmalessEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 963
    move/from16 v1, v20

    .end local v20    # "mssPacketSize":I
    .local v1, "mssPacketSize":I
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMssSize(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 964
    move/from16 v9, v25

    .end local v25    # "sipMobility":I
    .local v9, "sipMobility":I
    .restart local v42    # "sipUserAgent":Ljava/lang/String;
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSipMobility(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 965
    move/from16 v9, v26

    .end local v26    # "isEnableGruu":Z
    .local v9, "isEnableGruu":Z
    .restart local v25    # "sipMobility":I
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsEnableGruu(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 966
    move/from16 v20, v9

    move/from16 v9, v27

    .end local v27    # "isEnableSessionId":Z
    .local v9, "isEnableSessionId":Z
    .local v20, "isEnableGruu":Z
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsEnableSessionId(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 967
    move/from16 v9, v29

    .end local v29    # "audioEngineType":I
    .local v9, "audioEngineType":I
    .restart local v27    # "isEnableSessionId":Z
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setAudioEngineType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 968
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTextMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 969
    move/from16 v26, v1

    .end local v1    # "mssPacketSize":I
    .local v26, "mssPacketSize":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isVceConfigEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setVceConfigEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 970
    move/from16 v1, v23

    .end local v23    # "isGcfConfigEnable":Z
    .local v1, "isGcfConfigEnable":Z
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setGcfConfigEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 971
    move/from16 v9, v55

    .end local v55    # "isNsdsServiceEnabled":Z
    .local v9, "isNsdsServiceEnabled":Z
    .restart local v29    # "audioEngineType":I
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setNsdsServiceEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 972
    nop

    .end local v1    # "isGcfConfigEnable":Z
    .restart local v23    # "isGcfConfigEnable":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isMsrpBearerUsed()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMsrpBearerUsed(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 973
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSubscriberTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSubscriberTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 974
    move/from16 v1, v30

    .end local v30    # "isSubscribeReg":Z
    .local v1, "isSubscribeReg":Z
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSubscribeReg(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 975
    move/from16 v1, v37

    .end local v37    # "useKeepAlive":Z
    .local v1, "useKeepAlive":Z
    .restart local v30    # "isSubscribeReg":Z
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUseKeepAlive(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 976
    nop

    .end local v1    # "useKeepAlive":Z
    .restart local v37    # "useKeepAlive":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSelfPort()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSelfPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 977
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getScmVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setScmVersion(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 978
    move-object/from16 v1, v35

    .end local v35    # "msrpTransType":Ljava/lang/String;
    .local v1, "msrpTransType":Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMsrpTransType(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 979
    nop

    .end local v1    # "msrpTransType":Ljava/lang/String;
    .restart local v35    # "msrpTransType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getFullCodecOfferRequired()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsFullCodecOfferRequired(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 980
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRcsTelephonyFeatureTagRequired()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsRcsTelephonyFeatureTagRequired(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 981
    move-object/from16 v1, v53

    .end local v53    # "rcsProfile":Ljava/lang/String;
    .local v1, "rcsProfile":Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRcsProfile(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 982
    nop

    .end local v1    # "rcsProfile":Ljava/lang/String;
    .restart local v53    # "rcsProfile":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getIsTransportNeeded()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsTransportNeeded(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 983
    move/from16 v1, p10

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRat(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 984
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getDbrTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setDbrTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 985
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isTcpGracefulShutdownEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsTcpGracefulShutdownEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 986
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTcpRstUacErrorcode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTcpRstUacErrorcode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 987
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTcpRstUasErrorcode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTcpRstUasErrorcode(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 988
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPrivacyHeaderRestricted()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPrivacyHeaderRestricted(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 989
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getUsePemHeader()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUsePemHeader(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 990
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupportEct()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportEct(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 991
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getEarlyMediaRtpTimeoutTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setEarlyMediaRtpTimeoutTimer(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 992
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getAddHistinfo()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setAddHistinfo(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 993
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportedGeolocationPhase(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 994
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getUseProvisionalResponse100rel()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUseProvisionalResponse100rel(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 995
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getUse183OnProgressIncoming()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUse183OnProgressIncoming(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 996
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getUseQ850causeOn480()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUseQ850causeOn480(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 997
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupport183ForIr92v9Precondition()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupport183ForIr92v9Precondition(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 998
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupportLtePreferred()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportLtePreferred(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 999
    move/from16 v1, v58

    .end local v58    # "isSupportUpgradePrecondition":Z
    .local v1, "isSupportUpgradePrecondition":Z
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportUpgradePrecondition(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1000
    nop

    .end local v1    # "isSupportUpgradePrecondition":Z
    .restart local v58    # "isSupportUpgradePrecondition":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupportReplaceMerge()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportReplaceMerge(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1001
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupportAccessType()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportAccessType(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1002
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getLastPaniHeader()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setLastPaniHeader(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1003
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSelectTransportAfterTcpReset()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSelectTransportAfterTcpReset(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1004
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSrvccVersion(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1005
    invoke-static/range {v32 .. v32}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsSimMobility(Ljava/lang/Boolean;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1006
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMdecType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1007
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRetryInviteOnTcpReset()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRetryInviteOnTcpReset(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1008
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getEnableVerstat()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setEanbleVerstat(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1009
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryBaseTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRegRetryBaseTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1010
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryMaxTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setRegRetryMaxTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1011
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupportDualRcs(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1012
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isPttSupported()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPttSupported(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1013
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTryReregisterFromKeepalive()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setTryReregisterFromKeepalive(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1014
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSslType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSslType(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    .line 1015
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSupport199ProvisionalResponse()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSupport199ProvisionalResponse(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1017
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1018
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMno(Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1019
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getDuid()Ljava/lang/String;

    move-result-object v0

    .line 1021
    .local v0, "mdmnId":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1022
    move-object/from16 v0, v24

    .line 1024
    :cond_1d
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setInstanceId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1025
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    .line 1026
    .local v1, "token":Ljava/lang/String;
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setAccessToken(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1027
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v36

    if-eqz v36, :cond_1e

    .line 1028
    move-object/from16 v36, v0

    .end local v0    # "mdmnId":Ljava/lang/String;
    .local v36, "mdmnId":Ljava/lang/String;
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mMdecAccountManager:Lcom/sec/internal/ims/mdec/MdecAccountManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getMdecSaServerUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setAuthServerUrl(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    goto :goto_11

    .line 1027
    .end local v36    # "mdmnId":Ljava/lang/String;
    .restart local v0    # "mdmnId":Ljava/lang/String;
    :cond_1e
    move-object/from16 v36, v0

    .line 1030
    .end local v0    # "mdmnId":Ljava/lang/String;
    .end local v1    # "token":Ljava/lang/String;
    :goto_11
    move-object/from16 v1, v24

    move-object/from16 v0, v34

    goto :goto_12

    :cond_1f
    invoke-interface/range {v18 .. v18}, Lcom/sec/internal/ims/imsservice/ISimManager;->getDevMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1031
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMno(Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1032
    move-object/from16 v1, v24

    .end local v24    # "instanceId":Ljava/lang/String;
    .local v1, "instanceId":Ljava/lang/String;
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setInstanceId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-object/from16 v0, v34

    goto :goto_12

    .line 1030
    .end local v1    # "instanceId":Ljava/lang/String;
    .restart local v24    # "instanceId":Ljava/lang/String;
    :cond_20
    move-object/from16 v1, v24

    .line 1034
    .end local v24    # "instanceId":Ljava/lang/String;
    .restart local v1    # "instanceId":Ljava/lang/String;
    move-object/from16 v0, v34

    .end local v34    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setMno(Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1035
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setInstanceId(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1037
    :goto_12
    move/from16 v24, v8

    move-object/from16 v8, v50

    .end local v50    # "uuid":Ljava/lang/String;
    .local v8, "uuid":Ljava/lang/String;
    .local v24, "srvccVersion":I
    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setUuid(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1038
    move-object/from16 v34, v0

    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v34    # "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v36, v1

    .end local v1    # "instanceId":Ljava/lang/String;
    .local v36, "instanceId":Ljava/lang/String;
    const-string v1, "createUserAgent: TransportType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " port="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1039
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getSipPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1038
    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1040
    invoke-static/range {v19 .. v19}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createUserAgent: sessionRefresher="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v19

    .end local v19    # "sessionRefresher":Ljava/lang/String;
    .local v1, "sessionRefresher":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1043
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSessionRefresher(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    goto :goto_13

    .line 1040
    .end local v1    # "sessionRefresher":Ljava/lang/String;
    .restart local v19    # "sessionRefresher":Ljava/lang/String;
    :cond_21
    move-object/from16 v1, v19

    .line 1046
    .end local v19    # "sessionRefresher":Ljava/lang/String;
    .restart local v1    # "sessionRefresher":Ljava/lang/String;
    :goto_13
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getExtImpuList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_22

    .line 1047
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getExtImpuList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setLinkedImpuList(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1050
    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v1

    .end local v1    # "sessionRefresher":Ljava/lang/String;
    .restart local v19    # "sessionRefresher":Ljava/lang/String;
    const-string v1, "createUserAgent: hostname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v45, v2

    .end local v2    # "realm":Ljava/lang/String;
    .local v45, "realm":Ljava/lang/String;
    const-string v2, ", P-CSCF="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1052
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setHostname(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPcscfIp(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1055
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getAppId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setContactDisplayName(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1058
    invoke-virtual {v3, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setPhoneId(I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1060
    invoke-direct {v6, v7, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureTimer(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1061
    move-object/from16 v0, p0

    move-object/from16 v47, v35

    move/from16 v48, v37

    move-object/from16 v37, v53

    move/from16 v35, v30

    move/from16 v30, v23

    move/from16 v23, v26

    move-object/from16 v26, v36

    move/from16 v36, v58

    .end local v53    # "rcsProfile":Ljava/lang/String;
    .end local v58    # "isSupportUpgradePrecondition":Z
    .local v23, "mssPacketSize":I
    .local v26, "instanceId":Ljava/lang/String;
    .local v30, "isGcfConfigEnable":Z
    .local v35, "isSubscribeReg":Z
    .local v36, "isSupportUpgradePrecondition":Z
    .local v37, "rcsProfile":Ljava/lang/String;
    .restart local v47    # "msrpTransType":Ljava/lang/String;
    .restart local v48    # "useKeepAlive":Z
    move-object/from16 v1, p1

    move-object v2, v3

    move-object/from16 v50, v8

    const/16 v46, 0x1

    move-object v8, v3

    .end local v3    # "builder":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .local v8, "builder":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;
    .restart local v50    # "uuid":Ljava/lang/String;
    move/from16 v3, p5

    move/from16 v49, v4

    .end local v4    # "textMode":I
    .local v49, "textMode":I
    move-object v4, v5

    move-object/from16 v51, v5

    .end local v5    # "transport":Ljava/lang/String;
    .local v51, "transport":Ljava/lang/String;
    move/from16 v5, p12

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureSameOperatorOnTls(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1063
    move/from16 v0, p5

    move-object/from16 v2, v34

    move-object/from16 v1, v61

    .end local v34    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v61    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->setPdn(I)V

    .line 1064
    move-object/from16 v3, p8

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->setNetwork(Landroid/net/Network;)V

    .line 1065
    iget-object v4, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    if-nez v4, :cond_23

    .line 1066
    new-instance v4, Lcom/sec/internal/ims/imsservice/PaniGenerator;

    iget-object v5, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-direct {v4, v5, v0}, Lcom/sec/internal/ims/imsservice/PaniGenerator;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/PdnController;)V

    iput-object v4, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 1069
    :cond_23
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPdn()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getOperator()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5, v14}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->generate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 1070
    .local v0, "pani":Ljava/lang/String;
    if-nez v0, :cond_24

    .line 1071
    const-string v4, "createUserAgent: pani is null"

    invoke-static {v11, v14, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1072
    const/4 v4, 0x0

    return-object v4

    .line 1074
    :cond_24
    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setCurPani(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1075
    iget-object v4, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/sec/internal/ims/xq/att/ImsXqReporter;->isXqEnabled(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setIsXqEnabled(Z)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1078
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v4

    const-string v5, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v4, v5}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1079
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    .line 1080
    .local v4, "mdmnTypes":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "isJansky1":Z
    const/16 v17, 0x0

    .line 1082
    .local v17, "isSoftphone":Z
    move-object/from16 v34, v0

    .end local v0    # "pani":Ljava/lang/String;
    .local v34, "pani":Ljava/lang/String;
    const-string v0, "Jansky"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1083
    const-string v0, "JanskyPhase2"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_25

    if-eqz v9, :cond_25

    .line 1085
    const/4 v5, 0x1

    .line 1088
    :cond_25
    const-string v0, "Softphone"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1089
    const/16 v17, 0x1

    .line 1092
    :cond_26
    if-nez v5, :cond_27

    if-nez v17, :cond_27

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->isVceConfigEnabled()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 1093
    :cond_27
    const-string v0, "enable subscribe dialog"

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1094
    invoke-static/range {v46 .. v46}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->setSubscribeDialogEvent(Ljava/lang/Boolean;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;

    .line 1097
    :cond_28
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->setImsProfile(Lcom/sec/ims/settings/ImsProfile;)V

    .line 1098
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->build()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->setUaProfile(Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;)V

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v46, v2

    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v46, "mno":Lcom/sec/internal/ims/util/Mno;
    const-string v2, "createUserAgent:mno="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile$Builder;->build()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1102
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-nez v0, :cond_29

    .line 1103
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mThirdPartyFeatureTags:Ljava/util/List;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->setThirdPartyFeatureTags(Ljava/util/List;)V

    .line 1106
    :cond_29
    new-instance v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

    invoke-direct {v0, v6, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;-><init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;I)V

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->registerListener(Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;)V

    .line 1263
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->create()I

    .line 1265
    return-object v1
.end method

.method private getDeregistrationTimeout(Lcom/sec/ims/settings/ImsProfile;I)I
    .locals 3
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "rat"    # I

    .line 464
    invoke-virtual {p1, p2}, Lcom/sec/ims/settings/ImsProfile;->getDeregTimeout(I)I

    move-result v0

    .line 465
    .local v0, "deregistrationTimer":I
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    .line 467
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Under 1000 Deregi Timer : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipRegiMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    const/16 v0, 0xfa0

    .line 470
    :cond_0
    return v0
.end method

.method private getPreferredImpuOnPdn(II)Ljava/lang/String;
    .locals 4
    .param p1, "pdn"    # I
    .param p2, "phoneId"    # I

    .line 1409
    const/4 v0, 0x0

    .line 1410
    .local v0, "impu":Ljava/lang/String;
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentOnPdn(II)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1412
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v1, :cond_0

    .line 1413
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1414
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1415
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1416
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUserAgentOnPdn: phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pdn="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipRegiMgr"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1417
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1419
    :cond_0
    return-object v0
.end method

.method private getProfileIdByPhoneId(II)I
    .locals 1
    .param p1, "profileId"    # I
    .param p2, "phoneId"    # I

    .line 132
    mul-int/lit16 v0, p2, 0x3e8

    add-int/2addr v0, p1

    return v0
.end method

.method private getRecoveryActionCount()I
    .locals 1

    .line 474
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRecoveryActionCount:I

    return v0
.end method

.method private getUserAgent(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 7
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "impu"    # Lcom/sec/ims/util/ImsUri;

    .line 1361
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1362
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 1363
    .local v2, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    .line 1365
    .local v3, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1366
    goto :goto_0

    .line 1369
    :cond_1
    if-eqz v2, :cond_5

    invoke-virtual {v2, p1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1370
    if-eqz p2, :cond_4

    .line 1371
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/NameAddr;

    .line 1372
    .local v5, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {p2, v6}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1373
    return-object v1

    .line 1375
    .end local v5    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_2
    goto :goto_1

    :cond_3
    goto :goto_2

    .line 1377
    :cond_4
    return-object v1

    .line 1380
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v2    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v3    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_5
    :goto_2
    goto :goto_0

    .line 1382
    :cond_6
    const/4 v0, 0x0

    if-eqz p2, :cond_7

    .line 1384
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0

    .line 1387
    :cond_7
    return-object v0
.end method

.method private isAutoConfigNeeded(Ljava/util/Set;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 1269
    .local p1, "serviceSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1270
    .local v0, "tmp":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1271
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private onDeregisterTimeout(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
    .locals 9
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1582
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "ResipRegiMgr"

    const-string v2, "onDeregisterTimeout:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1583
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->clearUpdateRegisteringFlag()V

    .line 1585
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    const/16 v2, 0x86

    if-nez v0, :cond_2

    .line 1586
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v3, "onDeregisterTimeout: no object"

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1588
    invoke-static {}, Lcom/sec/ims/ImsRegistration;->getBuilder()Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    const/4 v1, -0x1

    .line 1589
    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setHandle(I)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    new-instance v1, Lcom/sec/ims/settings/ImsProfile;

    .line 1590
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/sec/ims/settings/ImsProfile;-><init>(Lcom/sec/ims/settings/ImsProfile;)V

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setImsProfile(Lcom/sec/ims/settings/ImsProfile;)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1591
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/ims/settings/ImsProfile;->getServiceSet(Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setServices(Ljava/util/Set;)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 1592
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setEpdgStatus(Z)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1593
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setPdnType(I)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1594
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUuid(ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setUuid(Ljava/lang/String;)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1595
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getInstanceId(IILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setInstanceId(Ljava/lang/String;)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    .line 1596
    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setNetwork(Landroid/net/Network;)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1597
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsRegistration$Builder;->setRegiRat(I)Lcom/sec/ims/ImsRegistration$Builder;

    move-result-object v0

    .line 1598
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration$Builder;->build()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1600
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    const-string v4, ""

    const/16 v5, 0x29

    const/4 v6, 0x0

    if-ne v1, v3, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v1

    const/16 v3, 0x48

    if-ne v1, v3, :cond_0

    .line 1602
    new-instance v1, Lcom/sec/ims/ImsRegistrationError;

    const/16 v7, 0x20

    invoke-direct {v1, v6, v4, v3, v7}, Lcom/sec/ims/ImsRegistrationError;-><init>(ILjava/lang/String;II)V

    invoke-virtual {p0, v0, v6, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->notifyImsRegistration(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V

    goto :goto_0

    .line 1606
    :cond_0
    new-instance v1, Lcom/sec/ims/ImsRegistrationError;

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    .line 1607
    invoke-virtual {v3}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    sget-object v7, Lcom/sec/internal/ims/util/SipErrorBase;->TEMPORARILY_UNAVAIABLE:Lcom/sec/ims/util/SipError;

    .line 1608
    invoke-virtual {v7}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    invoke-direct {v1, v3, v7, v5, v8}, Lcom/sec/ims/ImsRegistrationError;-><init>(ILjava/lang/String;II)V

    .line 1606
    invoke-virtual {p0, v0, v6, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->notifyImsRegistration(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V

    .line 1612
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1613
    const-string v1, "NoUserAgent"

    iput-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRecoveryReason:Ljava/lang/String;

    .line 1614
    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1616
    :cond_1
    invoke-virtual {p1, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 1617
    invoke-virtual {p1, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1618
    return-void

    .line 1621
    .end local v0    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_2
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1623
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getStateName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "InitialState"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1624
    const-string v1, "UaStateMismatch"

    iput-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRecoveryReason:Ljava/lang/String;

    .line 1625
    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1627
    :cond_3
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->deregisterLocal()V

    .line 1628
    return-void
.end method

.method private removeUserAgent(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
    .locals 5
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1703
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "removeUserAgent: task "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1704
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1703
    const-string v2, "ResipRegiMgr"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1706
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1707
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "removeUserAgent: UserAgent null"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1708
    return-void

    .line 1711
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1712
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "removeUserAgent: UserAgent handle "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1713
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1712
    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1714
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->terminate()V

    .line 1715
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1716
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 1717
    return-void
.end method

.method private verifyX509Certificate([Ljava/security/cert/X509Certificate;)V
    .locals 20
    .param p1, "certs"    # [Ljava/security/cert/X509Certificate;

    .line 1466
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "ResipRegiMgr"

    const-string/jumbo v0, "verifyX509Certificate()"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1468
    const/4 v4, 0x0

    .local v4, "verified":Z
    const/4 v5, 0x0

    .line 1469
    .local v5, "nameMatch":Z
    sget-object v6, Lcom/squareup/okhttp/internal/tls/OkHostnameVerifier;->INSTANCE:Lcom/squareup/okhttp/internal/tls/OkHostnameVerifier;

    .line 1470
    .local v6, "ohnv":Lcom/squareup/okhttp/internal/tls/OkHostnameVerifier;
    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v2, :cond_f

    array-length v0, v2

    const/4 v9, 0x1

    if-ge v0, v9, :cond_0

    goto/16 :goto_8

    .line 1477
    :cond_0
    :try_start_0
    const-string v0, "X509"

    invoke-static {v0}, Ljavax/net/ssl/TrustManagerFactory;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/TrustManagerFactory;

    move-result-object v0

    .line 1478
    .local v0, "tmf":Ljavax/net/ssl/TrustManagerFactory;
    move-object v10, v7

    check-cast v10, Ljava/security/KeyStore;

    invoke-virtual {v0, v10}, Ljavax/net/ssl/TrustManagerFactory;->init(Ljava/security/KeyStore;)V

    .line 1480
    invoke-virtual {v0}, Ljavax/net/ssl/TrustManagerFactory;->getTrustManagers()[Ljavax/net/ssl/TrustManager;

    move-result-object v10

    .line 1481
    .local v10, "tms":[Ljavax/net/ssl/TrustManager;
    aget-object v11, v10, v8

    check-cast v11, Ljavax/net/ssl/X509TrustManager;

    .line 1483
    .local v11, "xtm":Ljavax/net/ssl/X509TrustManager;
    const-string v12, "RSA"

    invoke-interface {v11, v2, v12}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/KeyStoreException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1484
    const/4 v4, 0x1

    .line 1487
    .end local v0    # "tmf":Ljavax/net/ssl/TrustManagerFactory;
    .end local v10    # "tms":[Ljavax/net/ssl/TrustManager;
    .end local v11    # "xtm":Ljavax/net/ssl/X509TrustManager;
    goto :goto_0

    .line 1485
    :catch_0
    move-exception v0

    .line 1486
    .local v0, "e":Ljava/security/GeneralSecurityException;
    const-string v10, "Verification failed"

    invoke-static {v3, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1489
    .end local v0    # "e":Ljava/security/GeneralSecurityException;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    .line 1490
    .local v0, "maxSimCount":I
    const/4 v10, 0x0

    .line 1493
    .local v10, "verifyId":I
    const/4 v10, 0x0

    :goto_1
    const-string v11, " / "

    const-string v12, "Checking task: "

    const-string/jumbo v13, "verifyId "

    if-ge v10, v0, :cond_9

    .line 1494
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", maxSimCount "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 1496
    .local v14, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-eqz v14, :cond_8

    invoke-virtual {v1, v10}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v15

    if-nez v15, :cond_1

    .line 1497
    move/from16 v17, v0

    goto/16 :goto_3

    .line 1502
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isPctMode()Z

    move-result v15

    .line 1503
    .local v15, "isPctMode":Z
    if-eqz v15, :cond_2

    invoke-interface {v14}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v7, :cond_2

    .line 1504
    const-string v7, "Skip verifY certificate names..."

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v3, v9, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendX509CertVerifyResponse(ZLjava/lang/String;)V

    .line 1506
    return-void

    .line 1509
    :cond_2
    if-eqz v4, :cond_7

    .line 1510
    const-string v7, "Verifying certificate names..."

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    invoke-virtual {v1, v10}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1513
    .local v8, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v9

    move/from16 v17, v0

    .end local v0    # "maxSimCount":I
    .local v17, "maxSimCount":I
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v9, v0, :cond_3

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v9, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v9, :cond_5

    .line 1514
    :cond_3
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPcscfHostname()Ljava/lang/String;

    move-result-object v0

    .line 1515
    .local v0, "hostname":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1516
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v18

    move/from16 v19, v5

    .end local v5    # "nameMatch":Z
    .local v19, "nameMatch":Z
    invoke-virtual/range {v18 .. v18}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1515
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1517
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1518
    move/from16 v0, v17

    move/from16 v5, v19

    const/4 v9, 0x1

    goto :goto_2

    .line 1521
    :cond_4
    const/4 v5, 0x0

    aget-object v9, v2, v5

    invoke-virtual {v6, v0, v9}, Lcom/squareup/okhttp/internal/tls/OkHostnameVerifier;->verify(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z

    move-result v5

    .line 1522
    .end local v19    # "nameMatch":Z
    .restart local v5    # "nameMatch":Z
    if-eqz v5, :cond_5

    .line 1523
    goto :goto_4

    .line 1525
    .end local v0    # "hostname":Ljava/lang/String;
    .end local v8    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_5
    move/from16 v0, v17

    const/4 v9, 0x1

    goto :goto_2

    .line 1512
    .end local v17    # "maxSimCount":I
    .local v0, "maxSimCount":I
    :cond_6
    move/from16 v17, v0

    move/from16 v19, v5

    .end local v0    # "maxSimCount":I
    .end local v5    # "nameMatch":Z
    .restart local v17    # "maxSimCount":I
    .restart local v19    # "nameMatch":Z
    goto :goto_3

    .line 1509
    .end local v17    # "maxSimCount":I
    .end local v19    # "nameMatch":Z
    .restart local v0    # "maxSimCount":I
    .restart local v5    # "nameMatch":Z
    :cond_7
    move/from16 v17, v0

    .end local v0    # "maxSimCount":I
    .restart local v17    # "maxSimCount":I
    goto :goto_3

    .line 1496
    .end local v15    # "isPctMode":Z
    .end local v17    # "maxSimCount":I
    .restart local v0    # "maxSimCount":I
    :cond_8
    move/from16 v17, v0

    .line 1493
    .end local v0    # "maxSimCount":I
    .end local v14    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .restart local v17    # "maxSimCount":I
    :goto_3
    add-int/lit8 v10, v10, 0x1

    move/from16 v0, v17

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto/16 :goto_1

    .end local v17    # "maxSimCount":I
    .restart local v0    # "maxSimCount":I
    :cond_9
    move/from16 v17, v0

    .line 1530
    .end local v0    # "maxSimCount":I
    .restart local v17    # "maxSimCount":I
    :goto_4
    if-eqz v4, :cond_d

    if-nez v5, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getMdecLineSlotIndex()I

    move-result v0

    const/4 v7, -0x1

    if-eq v0, v7, :cond_d

    .line 1531
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getMdecLineSlotIndex()I

    move-result v0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v7

    if-eq v0, v7, :cond_d

    .line 1532
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    const/4 v7, 0x1

    if-le v0, v7, :cond_d

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mMdecAccountManager:Lcom/sec/internal/ims/mdec/MdecAccountManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecActivated()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1533
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getMdecLineSlotIndex()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v0

    .line 1534
    .local v0, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-eqz v0, :cond_d

    .line 1535
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1536
    .local v9, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v14

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->isMdecProfile(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 1537
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v14, v15, :cond_a

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v14, v15, :cond_c

    .line 1538
    :cond_a
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPcscfHostname()Ljava/lang/String;

    move-result-object v14

    .line 1539
    .local v14, "hostname":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1541
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 1542
    const/4 v7, 0x1

    goto :goto_5

    .line 1544
    :cond_b
    const/4 v7, 0x0

    aget-object v15, v2, v7

    invoke-virtual {v6, v14, v15}, Lcom/squareup/okhttp/internal/tls/OkHostnameVerifier;->verify(Ljava/lang/String;Ljava/security/cert/X509Certificate;)Z

    move-result v5

    .line 1545
    if-eqz v5, :cond_c

    .line 1546
    goto :goto_6

    .line 1548
    .end local v9    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    .end local v14    # "hostname":Ljava/lang/String;
    :cond_c
    const/4 v7, 0x1

    goto :goto_5

    .line 1552
    .end local v0    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_d
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", verified "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", nameMatch "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    if-eqz v4, :cond_e

    if-eqz v5, :cond_e

    const/4 v3, 0x1

    goto :goto_7

    :cond_e
    const/4 v3, 0x0

    :goto_7
    const/4 v7, 0x0

    invoke-virtual {v0, v3, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendX509CertVerifyResponse(ZLjava/lang/String;)V

    .line 1556
    return-void

    .line 1471
    .end local v10    # "verifyId":I
    .end local v17    # "maxSimCount":I
    :cond_f
    :goto_8
    const-string/jumbo v0, "there is no certificate"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1472
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendX509CertVerifyResponse(ZLjava/lang/String;)V

    .line 1473
    return-void
.end method


# virtual methods
.method protected clearTask(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 523
    const-string v0, "ResipRegiMgr"

    const-string v1, "clearTask"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->clearTask(I)V

    .line 526
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    if-nez v1, :cond_0

    .line 529
    const-string/jumbo v1, "should not be here"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    return-void

    .line 533
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 534
    .local v0, "removeUaIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 535
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->isMdecProfile(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 536
    goto :goto_0

    .line 538
    :cond_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    if-ne v3, p1, :cond_2

    .line 539
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->terminate()V

    .line 540
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v3

    invoke-direct {p0, v3, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 542
    .end local v2    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_2
    goto :goto_0

    .line 543
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 544
    .local v2, "id":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    .end local v2    # "id":I
    goto :goto_1

    .line 546
    :cond_4
    return-void
.end method

.method protected configure(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 1560
    const-string v0, "ResipRegiMgr"

    const-string v1, "configure:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1561
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    .line 1563
    .local v0, "stackIf":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 1565
    .local v1, "imei":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1566
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getFormattedDeviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1568
    :cond_0
    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configRegistration(ILjava/lang/String;)V

    .line 1569
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    .line 1570
    const-string/jumbo v4, "srvcc_version"

    invoke-static {v2, p1, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    .line 1571
    .local v2, "srvccVersion":I
    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configSrvcc(II)V

    .line 1572
    return-void
.end method

.method protected deregisterInternal(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
    .locals 7
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "local"    # Z

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deregister: task="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " local="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 381
    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    const/16 v0, 0x91

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 384
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(I)V

    .line 386
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_3

    .line 387
    const-string v0, "deregister: ua is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 389
    const-string v0, "deregister: this task will be deleted. do nothing"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    return-void

    .line 392
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 393
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_0

    .line 395
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 397
    :goto_0
    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 398
    return-void

    .line 401
    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-direct {p0, p1, v0, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureRCS(Lcom/sec/internal/ims/imsservice/RegisterTask;ZI)V

    .line 403
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getTaskInfo(Lcom/sec/internal/ims/imsservice/RegisterTask;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "deregisterInternal : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 403
    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 405
    const v0, 0x11020002

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",DEREGI:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 405
    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 407
    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 408
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 409
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v2, 0x0

    .line 412
    .local v2, "isPresenceRegistered":Z
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 413
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v3, :cond_4

    .line 414
    const-string/jumbo v4, "presence"

    invoke-virtual {v3, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v2

    .line 417
    :cond_4
    invoke-virtual {v0, p2, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->deregister(ZZ)V

    .line 420
    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    const/16 v6, 0x6b

    if-ne v4, v5, :cond_5

    .line 421
    invoke-virtual {p0, v6, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 422
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    const/16 v5, 0xd

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getDeregistrationTimeout(Lcom/sec/ims/settings/ImsProfile;I)I

    move-result v4

    int-to-long v4, v4

    .line 421
    invoke-virtual {p0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_1

    .line 423
    :cond_5
    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->OPTUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_6

    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_6

    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_7

    .line 424
    :cond_6
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_7

    .line 425
    const-string v4, "KOR, OPTUS,KODO TELUS Emergency no need to Dereg Timer"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 426
    :cond_7
    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_8

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 427
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v4

    const/16 v5, 0x48

    if-ne v4, v5, :cond_8

    .line 428
    const-string v4, "block Registration Retries for the T3402 Timer on Epdg"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 429
    :cond_8
    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_9

    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_ROMANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_a

    .line 430
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v4

    const/16 v5, 0x1b

    if-ne v4, v5, :cond_a

    .line 431
    const-string v4, "EPDG Deregister, set as default dereg timeout"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    invoke-virtual {p0, v6, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v4, 0xfa0

    invoke-virtual {p0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 433
    :cond_a
    iget-object v4, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_b

    .line 434
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v4

    const/16 v5, 0x17

    if-ne v4, v5, :cond_b

    .line 435
    const-string v4, "APM/PWR OFF case. We don\'t have much time! Wait 2.5 sec!"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    invoke-virtual {p0, v6, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v4, 0x9c4

    invoke-virtual {p0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 440
    :cond_b
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v4, :cond_c

    .line 441
    invoke-virtual {p0, v6, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 443
    :cond_c
    invoke-virtual {p0, v6, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 444
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v5

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getDeregistrationTimeout(Lcom/sec/ims/settings/ImsProfile;I)I

    move-result v4

    int-to-long v4, v4

    .line 443
    invoke-virtual {p0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 447
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v4, :cond_d

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->needKeepEmergencyTask()Z

    move-result v1

    if-eqz v1, :cond_e

    :cond_d
    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v4, :cond_f

    .line 448
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v4, :cond_f

    .line 449
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v1

    const/16 v4, 0x1e

    if-ne v1, v4, :cond_f

    .line 451
    :cond_e
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 455
    :cond_f
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v4, :cond_10

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v4, :cond_10

    .line 456
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v4, :cond_11

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->needKeepEmergencyTask()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 457
    :cond_10
    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 460
    :cond_11
    const/16 v1, 0x64

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(ILjava/lang/Object;)V

    .line 461
    return-void
.end method

.method public dump()V
    .locals 6

    .line 1981
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->dump()V

    .line 1983
    const-string v0, "ResipRegiMgr"

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 1984
    const-string v1, "Dump of UserAgents:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 1985
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1986
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    .line 1987
    .local v3, "profile":Lcom/sec/ims/settings/ImsProfile;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UserAgent ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "] State: ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getStateName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "], Profile: ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1988
    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "(#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1987
    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 1989
    .end local v2    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v3    # "profile":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_0

    .line 1991
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->dump()V

    .line 1992
    return-void
.end method

.method public getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;
    .locals 3
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1285
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1286
    const-string v1, "ResipRegiMgr"

    const-string v2, "getImsiByUserAgent: ua is null!"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1287
    return-object v0

    .line 1290
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/ISimManager;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/-$$Lambda$nOkr5LEFr2CGyJZswBZLJg0StHs;->INSTANCE:Lcom/sec/internal/ims/imsservice/-$$Lambda$nOkr5LEFr2CGyJZswBZLJg0StHs;

    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    .line 1291
    invoke-virtual {v1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1290
    return-object v0
.end method

.method public getImsiByUserAgentHandle(I)Ljava/lang/String;
    .locals 2
    .param p1, "handle"    # I
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1302
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1303
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsiByUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;
    .locals 7

    .line 1842
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1843
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/ImsRegistration;>;"
    const/4 v1, 0x0

    .local v1, "phoneId":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1844
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getImsRegistrations()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/ImsRegistration;

    .line 1845
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-nez v3, :cond_1

    .line 1846
    goto :goto_1

    .line 1850
    :cond_1
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getRegisterTaskByRegHandle(I)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v4

    .line 1851
    .local v4, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v5, v6, :cond_2

    .line 1852
    goto :goto_1

    .line 1855
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1856
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_1

    .line 1843
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1860
    .end local v1    # "phoneId":I
    :cond_4
    const/4 v1, 0x0

    new-array v1, v1, [Lcom/sec/ims/ImsRegistration;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/sec/ims/ImsRegistration;

    return-object v1
.end method

.method public getRegistrationInfoByServiceType(Ljava/lang/String;I)Lcom/sec/ims/ImsRegistration;
    .locals 7
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 1865
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getImsRegistrations()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 1866
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_9

    .line 1867
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    if-eq v2, p2, :cond_1

    .line 1869
    goto :goto_0

    .line 1872
    :cond_1
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v2

    if-eqz v2, :cond_2

    .line 1873
    goto :goto_0

    .line 1876
    :cond_2
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-nez v2, :cond_9

    .line 1878
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v2

    invoke-virtual {p0, v2, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getRegisterTask(II)Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v2

    .line 1879
    .local v2, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v3, v4, :cond_3

    .line 1880
    goto :goto_0

    .line 1883
    :cond_3
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/sec/internal/ims/config/ImsUtil;->isMatchedService(Ljava/util/Set;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1884
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1885
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v0

    .line 1887
    .local v0, "updatedServiceList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    if-nez v3, :cond_4

    .line 1888
    return-object v1

    .line 1891
    :cond_4
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1892
    .local v4, "imsService":Ljava/lang/String;
    const-string v5, "mmtel"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1893
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v5

    iget v5, v5, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v6, 0xd

    if-ne v5, v6, :cond_5

    .line 1894
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v5

    iget-boolean v5, v5, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v5, :cond_6

    .line 1895
    :cond_5
    invoke-interface {v0, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1897
    .end local v4    # "imsService":Ljava/lang/String;
    :cond_6
    goto :goto_1

    .line 1899
    :cond_7
    new-instance v3, Lcom/sec/ims/ImsRegistration;

    invoke-direct {v3, v1, v0}, Lcom/sec/ims/ImsRegistration;-><init>(Lcom/sec/ims/ImsRegistration;Ljava/util/Set;)V

    return-object v3

    .line 1901
    .end local v0    # "updatedServiceList":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_8
    return-object v1

    .line 1906
    .end local v1    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v2    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_9
    goto/16 :goto_0

    .line 1908
    :cond_a
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 3
    .param p1, "handle"    # I

    .line 1391
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1392
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 1393
    return-object v1

    .line 1395
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_0
    goto :goto_0

    .line 1396
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserAgent(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1
    .param p1, "service"    # Ljava/lang/String;

    .line 1337
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method public getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 7
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 1341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUserAgent, phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1342
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1343
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 1344
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 1346
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1347
    goto :goto_0

    .line 1350
    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3, p1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1351
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getUserAgent, reg.getPhoneId()="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    if-ne v5, p2, :cond_2

    .line 1353
    return-object v2

    .line 1356
    .end local v2    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_2
    goto :goto_0

    .line 1357
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 12
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 1307
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    const-string v1, ""

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUserAgentByImsi : Argument imsi = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipRegiMgr"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1309
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1310
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v5

    .line 1311
    .local v5, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    .line 1313
    .local v6, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 1314
    goto :goto_0

    .line 1317
    :cond_1
    if-eqz v5, :cond_2

    invoke-virtual {v5, p1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1318
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v7

    .line 1319
    .local v7, "phoneId":I
    invoke-static {v7}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v8

    .line 1320
    .local v8, "subId":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getUserAgentByImsi, phoneId="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ",subId="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v9, v8}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v9

    .line 1322
    .local v9, "imsiReg":Ljava/lang/String;
    if-eqz v9, :cond_2

    .line 1323
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getUserAgentByImsi imsi = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v7, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1324
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual {v9, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1325
    return-object v4

    .line 1329
    .end local v4    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v5    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v6    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v7    # "phoneId":I
    .end local v8    # "subId":I
    .end local v9    # "imsiReg":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 1330
    :cond_3
    return-object v0

    .line 1332
    :cond_4
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method public getUserAgentByPhoneId(ILjava/lang/String;)[Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "service"    # Ljava/lang/String;

    .line 1423
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1424
    .local v0, "res":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/UserAgent;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1425
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    if-ne v3, p1, :cond_2

    .line 1426
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 1427
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 1429
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1430
    goto :goto_0

    .line 1432
    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3, p2}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1433
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1436
    .end local v2    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_2
    goto :goto_0

    .line 1437
    :cond_3
    const/4 v1, 0x0

    new-array v1, v1, [Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/sec/internal/ims/imsservice/UserAgent;

    return-object v1
.end method

.method public getUserAgentByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 4
    .param p1, "regId"    # I

    .line 1275
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1276
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 1277
    .local v2, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v3

    if-ne v3, p1, :cond_0

    .line 1278
    return-object v1

    .line 1280
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v2    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 1281
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUserAgentOnPdn(II)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 3
    .param p1, "pdn"    # I
    .param p2, "phoneId"    # I

    .line 1400
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1401
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPdn()I

    move-result v2

    if-ne v2, p1, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 1402
    return-object v1

    .line 1404
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_0
    goto :goto_0

    .line 1405
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 1817
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x1e

    const-string v2, "ResipRegiMgr"

    if-eq v0, v1, :cond_4

    const/16 v1, 0x6b

    if-eq v0, v1, :cond_3

    const/16 v1, 0x97

    if-eq v0, v1, :cond_1

    const/16 v1, 0x195

    if-eq v0, v1, :cond_0

    .line 1836
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->handleMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 1828
    :cond_0
    const-string v0, "EVENT_REMOVE_UA"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1829
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeUserAgent(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1830
    goto :goto_1

    .line 1832
    :cond_1
    const-string v0, "EVENT_NETWORK_SUSPENDED"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1833
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0, v0, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->onSuspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 1834
    goto :goto_1

    .line 1819
    :cond_3
    const-string v0, "EVENT_DEREGISTER_TIMEOUT"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1820
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->onDeregisterTimeout(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1821
    goto :goto_1

    .line 1823
    :cond_4
    const-string v0, "EVENT_REQUEST_X509_CERT_VERIFY"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1824
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/security/cert/X509Certificate;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->verifyX509Certificate([Ljava/security/cert/X509Certificate;)V

    .line 1825
    nop

    .line 1838
    :goto_1
    return-void
.end method

.method public init()V
    .locals 3

    .line 122
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "UaHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandlerThread:Landroid/os/HandlerThread;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 125
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaHandler:Landroid/os/Handler;

    .line 126
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    .line 127
    .local v0, "stackIf":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    new-instance v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$EventListener;-><init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerUaListener(ILcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;)V

    .line 128
    return-void
.end method

.method protected onDeregistered(Lcom/sec/internal/ims/imsservice/RegisterTask;ZLcom/sec/ims/util/SipError;I)V
    .locals 2
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "isRequestedDeregi"    # Z
    .param p3, "error"    # Lcom/sec/ims/util/SipError;
    .param p4, "retryAfter"    # I

    .line 1757
    invoke-super {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onDeregistered(Lcom/sec/internal/ims/imsservice/RegisterTask;ZLcom/sec/ims/util/SipError;I)V

    .line 1759
    const/16 v0, 0x86

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1760
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(I)V

    .line 1761
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRecoveryActionCount:I

    .line 1764
    :cond_0
    const/16 v0, 0x6b

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(ILjava/lang/Object;)V

    .line 1765
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeUserAgent(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1766
    return-void
.end method

.method protected onFlightModeOn(I)V
    .locals 8
    .param p1, "airplaneModeOn"    # I

    .line 1793
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onFlightModeOn(I)V

    .line 1795
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 1796
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 1797
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1798
    .local v2, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v4, :cond_1

    .line 1799
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1800
    .local v3, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v3, :cond_0

    .line 1801
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 1802
    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onFlightModeOn UserAgent handle "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ResipRegiMgr"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1803
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->terminate()V

    .line 1804
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->unRegisterListener()V

    .line 1805
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v6

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1806
    const/4 v5, 0x0

    iput-object v5, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 1808
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 1810
    .end local v2    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    .end local v3    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_1
    goto :goto_1

    .line 1796
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1813
    .end local v0    # "phoneId":I
    :cond_3
    return-void
.end method

.method protected onImsProfileUpdated(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1442
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onImsProfileUpdated(I)V

    .line 1444
    const-string v0, "ResipRegiMgr"

    const-string v1, "onImsProfileUpdated:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1445
    return-void
.end method

.method protected onManualDeregister(IZI)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "isExplicitDeregi"    # Z
    .param p3, "phoneId"    # I

    .line 1785
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onManualDeregister(IZI)V

    .line 1787
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onManualDeregister: profile id - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    return-void
.end method

.method protected onManualRegister(Lcom/sec/ims/settings/ImsProfile;I)V
    .locals 2
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 1778
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onManualRegister(Lcom/sec/ims/settings/ImsProfile;I)V

    .line 1780
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onManualRegister: profile "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipRegiMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1781
    return-void
.end method

.method protected onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
    .locals 3
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1632
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1633
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "ResipRegiMgr"

    const-string v2, "onPdnDisconnected:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1634
    return-void
.end method

.method protected onRegisterError(Lcom/sec/internal/ims/imsservice/RegisterTask;ILcom/sec/ims/util/SipError;I)V
    .locals 5
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "handle"    # I
    .param p3, "error"    # Lcom/sec/ims/util/SipError;
    .param p4, "retryAfter"    # I

    .line 1638
    const/16 v0, 0x86

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "ResipRegiMgr"

    if-eqz v1, :cond_0

    .line 1639
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v4, "onRegisterError. Remove RegisteringRecovery message"

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1641
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(I)V

    .line 1642
    iput v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRecoveryActionCount:I

    .line 1645
    :cond_0
    const/16 v0, 0x6b

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1646
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1647
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v4, "onRegisterError. Remove EVENT_DEREGISTER_TIMEOUT"

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1649
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(ILjava/lang/Object;)V

    .line 1650
    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 1651
    const/16 v0, 0x29

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1654
    :cond_2
    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setEpdgHandoverInProgress(Z)V

    .line 1655
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegisterError: profile "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1656
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " erroCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1655
    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1658
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->UNAUTHORIZED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p3}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1660
    return-void

    .line 1662
    :cond_3
    invoke-super {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onRegisterError(Lcom/sec/internal/ims/imsservice/RegisterTask;ILcom/sec/ims/util/SipError;I)V

    .line 1665
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->reportRegistrationStatus(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1666
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->reportRegistrationCount(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1667
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->REGI:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "REGISTRATION FAILED : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;)V

    .line 1669
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_5

    .line 1670
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    .line 1671
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p3}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1672
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getFailureCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_4

    .line 1673
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeUserAgent(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1678
    :cond_4
    return-void

    .line 1680
    :cond_5
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_6

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->MISSING_P_ASSOCIATED_URI:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p3}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    .line 1684
    :cond_6
    iget-boolean v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    if-eqz v0, :cond_7

    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_7

    .line 1686
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "Dont Remove the user Agent for Refresh Reg ,Re-register to be triggered"

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1689
    :cond_7
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1690
    .local v0, "taskUa":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v1

    if-ne v1, p2, :cond_8

    .line 1691
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeUserAgent(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_0

    .line 1692
    :cond_8
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 1693
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "remove user agent not in the RegisterTask: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1695
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1696
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->terminate()V

    .line 1697
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->unRegisterListener()V

    .line 1700
    .end local v0    # "taskUa":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_9
    :goto_0
    return-void
.end method

.method protected onRegistered(Lcom/sec/internal/ims/imsservice/RegisterTask;)V
    .locals 5
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1729
    const/16 v0, 0x86

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1730
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(I)V

    .line 1731
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRecoveryActionCount:I

    .line 1734
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1735
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_1

    .line 1737
    return-void

    .line 1740
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 1741
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-nez v1, :cond_2

    .line 1743
    return-void

    .line 1745
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/ImsRegistration;->setRegiRat(I)V

    .line 1746
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/ImsRegistration;->setCurrentRat(I)V

    .line 1747
    iput-object v1, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReg:Lcom/sec/ims/ImsRegistration;

    .line 1748
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v2

    .line 1749
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v3

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getRegistrationInfoId(II)I

    move-result v3

    .line 1748
    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->addImsRegistration(ILcom/sec/ims/ImsRegistration;)V

    .line 1751
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onRegistered(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1752
    return-void
.end method

.method protected onSubscribeError(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/ims/util/SipError;)V
    .locals 3
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 1721
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSubscribeError: profile "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1722
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " erroCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1721
    const-string v2, "ResipRegiMgr"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1724
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->onSubscribeError(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/ims/util/SipError;)V

    .line 1725
    return-void
.end method

.method public onSuspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
    .locals 8
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "state"    # Z

    .line 483
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-eqz v0, :cond_5

    .line 484
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 485
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getSuspendState()Z

    move-result v1

    if-eq v1, p2, :cond_5

    .line 486
    if-eqz p2, :cond_0

    const-string v1, "Suspend : "

    goto :goto_0

    :cond_0
    const-string v1, "Resume : "

    .line 487
    .local v1, "action":Ljava/lang/String;
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getNetworkEvent()Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v2

    .line 488
    .local v2, "networkEvent":Lcom/sec/internal/ims/net/NetworkEvent;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 488
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 490
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->suspended(Z)V

    .line 494
    const/16 v3, 0x86

    if-eqz p2, :cond_1

    .line 495
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 496
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->removeMessages(I)V

    goto :goto_1

    .line 499
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_2

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_2

    .line 500
    invoke-virtual {p0, v3, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 501
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getTimerF()I

    move-result v4

    int-to-long v4, v4

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    .line 502
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getRecoveryActionCount()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    int-to-long v6, v6

    mul-long/2addr v4, v6

    .line 501
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 500
    invoke-virtual {p0, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 508
    :cond_2
    const/16 v3, 0x20

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_3

    .line 509
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendEmptyMessage(I)Z

    .line 511
    :cond_3
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 514
    :cond_4
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsIconManager(I)Lcom/sec/internal/ims/imsservice/ImsIconManager;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 515
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getImsIconManager(I)Lcom/sec/internal/ims/imsservice/ImsIconManager;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 519
    .end local v0    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v1    # "action":Ljava/lang/String;
    .end local v2    # "networkEvent":Lcom/sec/internal/ims/net/NetworkEvent;
    :cond_5
    return-void
.end method

.method protected registerInternal(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;Ljava/util/Set;)V
    .locals 30
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "pcscf"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 137
    .local p3, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move-object/from16 v12, p3

    const-string v0, ""

    .line 138
    .local v0, "pcscfLog":Ljava/lang/String;
    sget-boolean v1, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->SHIP_BUILD:Z

    if-nez v1, :cond_0

    .line 139
    move-object/from16 v0, p2

    move-object v11, v0

    goto :goto_0

    .line 138
    :cond_0
    move-object v11, v0

    .line 141
    .end local v0    # "pcscfLog":Ljava/lang/String;
    .local v11, "pcscfLog":Ljava/lang/String;
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerInternal: task="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " pcscf="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " services="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 141
    const-string v10, "ResipRegiMgr"

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    .line 146
    .local v9, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0x12

    const/4 v8, 0x0

    if-ne v0, v1, :cond_4

    .line 147
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_4

    .line 148
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 149
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->isVoWiFiSupported(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    .line 150
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "update geo location"

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 152
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 153
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v0, :cond_4

    .line 154
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v8}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 159
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_4
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-direct {v13, v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 160
    .local v7, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/16 v6, 0x86

    if-eqz v7, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_9

    .line 161
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_5

    .line 162
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "registerInternal: skip re-register during deregistration"

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 164
    return-void

    .line 167
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "registerInternal: re-register is not allowed if not registered. Delete UA first."

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 171
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isUSA()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 172
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 173
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 174
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 175
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 176
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 177
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 178
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isEngMode()Z

    move-result v0

    if-nez v0, :cond_8

    .line 182
    const-string v0, "User debugging mode : UA is not deleted.."

    invoke-virtual {v14, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 183
    invoke-virtual {v13, v6, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 186
    :cond_7
    return-void

    .line 179
    :cond_8
    const-string v0, "ENG debugging mode : UA is not deleted.."

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "UA is not deleted.."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    :cond_9
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v5

    .line 193
    .local v5, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRcsPolicyManager:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-virtual {v0, v14, v5}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->doRcsConfig(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 194
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "trigger RCS autoconfiguration"

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 195
    return-void

    .line 198
    :cond_a
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const/4 v4, 0x1

    invoke-direct {v13, v14, v4, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->configureRCS(Lcom/sec/internal/ims/imsservice/RegisterTask;ZI)V

    .line 200
    const/4 v0, 0x0

    .line 201
    .local v0, "impu":Ljava/lang/String;
    iget-object v1, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mSimManagers:Ljava/util/List;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 202
    .local v16, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v16, :cond_b

    .line 203
    return-void

    .line 205
    :cond_b
    iget-object v1, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getNextImpuType()I

    move-result v1

    if-ne v1, v4, :cond_c

    .line 207
    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto/16 :goto_3

    .line 208
    :cond_c
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    const/16 v2, 0xb

    if-eqz v1, :cond_10

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->isUicclessEmergency()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 209
    const-string/jumbo v1, "profile.hasEmergencySupport() && profile.isUicclessEmergency()"

    invoke-static {v10, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->getEmergencyImpu()Ljava/lang/String;

    move-result-object v0

    .line 212
    iget-object v1, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v3, :cond_d

    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 213
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->hasEmergencyServiceOnly(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 214
    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto/16 :goto_3

    .line 215
    :cond_d
    iget-object v1, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v1

    if-nez v1, :cond_f

    .line 216
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-direct {v13, v2, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPreferredImpuOnPdn(II)Ljava/lang/String;

    move-result-object v1

    .line 217
    .local v1, "imsImpu":Ljava/lang/String;
    if-eqz v1, :cond_e

    .line 218
    move-object v0, v1

    .line 220
    .end local v1    # "imsImpu":Ljava/lang/String;
    :cond_e
    move-object v6, v0

    goto/16 :goto_3

    .line 256
    :cond_f
    move-object v6, v0

    goto/16 :goto_3

    .line 221
    :cond_10
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->isUicclessEmergency()Z

    move-result v1

    if-nez v1, :cond_16

    .line 222
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string/jumbo v3, "profile.hasEmergencySupport() && !profile.isUicclessEmergency()"

    invoke-static {v10, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 234
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-direct {v13, v2, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPreferredImpuOnPdn(II)Ljava/lang/String;

    move-result-object v1

    .line 235
    .restart local v1    # "imsImpu":Ljava/lang/String;
    if-eqz v1, :cond_11

    .line 236
    move-object v0, v1

    .line 239
    :cond_11
    iget-object v2, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_14

    iget-object v2, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_12

    goto :goto_1

    .line 245
    :cond_12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    iget-object v2, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_13

    iget-object v2, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_13

    iget-object v2, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->H3G_AT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_15

    .line 248
    :cond_13
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v13, v9, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPublicUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 241
    :cond_14
    :goto_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 242
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v13, v9, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPublicUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v0

    .line 251
    :cond_15
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "impu : "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 252
    .end local v1    # "imsImpu":Ljava/lang/String;
    move-object v6, v0

    goto :goto_3

    .line 253
    :cond_16
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v13, v9, v1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPublicUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 256
    .end local v0    # "impu":Ljava/lang/String;
    .local v6, "impu":Ljava/lang/String;
    :goto_3
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    const-string v2, ""

    if-eq v0, v1, :cond_17

    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_18

    :cond_17
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->isUicclessEmergency()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_4

    .line 259
    :cond_18
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 260
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "error : invalid IMPU"

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 261
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getTaskInfo(Lcom/sec/internal/ims/imsservice/RegisterTask;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "registerInternal : error - invalid IMPU"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 262
    const/high16 v0, 0x11020000

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",REG FAIL:INVALD IMPU"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 263
    invoke-virtual {v14, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 264
    return-void

    .line 268
    :cond_19
    :goto_4
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getTaskInfo(Lcom/sec/internal/ims/imsservice/RegisterTask;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "registerInternal : "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 269
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getFilteredReason()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 270
    .local v1, "str":Ljava/lang/String;
    const/high16 v3, 0x11000000

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",RMSVC,"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 271
    .end local v1    # "str":Ljava/lang/String;
    const/4 v4, 0x1

    goto :goto_5

    .line 272
    :cond_1a
    const v0, 0x11020001

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",REGI:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 274
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getReason()Ljava/lang/String;

    move-result-object v8

    .line 275
    .local v8, "reason":Ljava/lang/String;
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->startTimsTimer(Ljava/lang/String;)V

    .line 276
    invoke-virtual {v14, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 277
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_1b

    .line 278
    const/4 v4, 0x1

    iput-boolean v4, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    goto :goto_6

    .line 277
    :cond_1b
    const/4 v4, 0x1

    .line 280
    :goto_6
    const/4 v3, 0x0

    iput-boolean v3, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingUpdate:Z

    .line 281
    iput-boolean v3, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasForcedPendingUpdate:Z

    .line 282
    iput-boolean v3, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingEpdgHandover:Z

    .line 283
    iput-boolean v3, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mImmediatePendingUpdate:Z

    .line 285
    if-nez v7, :cond_20

    .line 286
    iget-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->isIPSecAllow()Z

    move-result v18

    .line 287
    .local v18, "ipsecAllow":Z
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v1, "register: creating UserAgent."

    invoke-static {v10, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 288
    const/4 v0, 0x0

    .line 289
    .local v0, "ifacename":Ljava/lang/String;
    iget-object v1, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mContext:Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 290
    .local v2, "rcsAs":Ljava/lang/String;
    const-string v1, "jibe"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 291
    iget-object v1, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mRcsPolicyManager:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    iget-object v3, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, v14, v3, v15}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->changeRcsIfacename(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    move-object/from16 v20, v0

    goto :goto_7

    .line 293
    :cond_1c
    iget-object v1, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/imsservice/PdnController;->getInterfaceName(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    .line 296
    .end local v0    # "ifacename":Ljava/lang/String;
    .local v20, "ifacename":Ljava/lang/String;
    :goto_7
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPcscfHostname()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v21

    iget-object v1, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    .line 297
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v22

    .line 298
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRcsRegistrationBuilder()Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    move-result-object v23

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v24

    .line 296
    move-object/from16 v0, p0

    move-object/from16 v25, v1

    move-object v1, v9

    move-object/from16 v26, v2

    .end local v2    # "rcsAs":Ljava/lang/String;
    .local v26, "rcsAs":Ljava/lang/String;
    move-object v2, v3

    const/16 v19, 0x0

    move-object/from16 v3, p2

    move/from16 v27, v4

    move-object/from16 v4, p3

    move-object/from16 v28, v5

    .end local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .local v28, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    move/from16 v5, v21

    move-object/from16 v21, v6

    const/16 v15, 0x86

    .end local v6    # "impu":Ljava/lang/String;
    .local v21, "impu":Ljava/lang/String;
    move-object/from16 v17, v7

    .end local v7    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v17, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    move/from16 v7, v18

    move-object/from16 v19, v8

    .end local v8    # "reason":Ljava/lang/String;
    .local v19, "reason":Ljava/lang/String;
    move-object/from16 v8, v25

    move-object/from16 v25, v9

    .end local v9    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .local v25, "profile":Lcom/sec/ims/settings/ImsProfile;
    move-object/from16 v9, v20

    move-object/from16 v29, v10

    move/from16 v10, v22

    move-object/from16 v22, v11

    .end local v11    # "pcscfLog":Ljava/lang/String;
    .local v22, "pcscfLog":Ljava/lang/String;
    move-object/from16 v11, v23

    move/from16 v12, v24

    invoke-direct/range {v0 .. v12}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->createUserAgent(Lcom/sec/ims/settings/ImsProfile;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;ILjava/lang/String;ZLandroid/net/Network;Ljava/lang/String;ILcom/sec/internal/ims/imsservice/RcsRegistration$Builder;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v7

    .line 299
    .end local v17    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v7    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v7, :cond_1e

    .line 300
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mUaList:Ljava/util/Map;

    invoke-virtual/range {v25 .. v25}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-direct {v13, v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getProfileIdByPhoneId(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iput-object v7, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 302
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v14, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 304
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->INITIAL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    invoke-virtual {v14, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiRequestType(Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;)V

    .line 305
    sget-object v0, Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;->REGI:Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;

    const-string v1, "SEND SIP REGISTER"

    invoke-static {v0, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->lazer(Lcom/sec/internal/ims/util/IMSLog$LAZER_TYPE;Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;)V

    .line 309
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 310
    invoke-virtual {v13, v15, v14}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x2

    .line 311
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getTimerF()I

    move-result v3

    int-to-long v3, v3

    mul-long/2addr v3, v1

    .line 312
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getRecoveryActionCount()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    int-to-long v1, v1

    mul-long/2addr v3, v1

    .line 311
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 310
    invoke-virtual {v13, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-object/from16 v1, v29

    goto :goto_8

    .line 309
    :cond_1d
    move-object/from16 v1, v29

    goto :goto_8

    .line 315
    :cond_1e
    const-string/jumbo v0, "register: fail creating UserAgent."

    move-object/from16 v1, v29

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    const/4 v0, 0x0

    iput-object v0, v14, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 317
    iget-object v0, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    invoke-virtual {v0, v2, v14}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 318
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v14, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_8

    .line 320
    :cond_1f
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v14, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 323
    .end local v18    # "ipsecAllow":Z
    .end local v20    # "ifacename":Ljava/lang/String;
    .end local v26    # "rcsAs":Ljava/lang/String;
    :goto_8
    move-object/from16 v2, p2

    move-object/from16 v4, p3

    move-object/from16 v6, v21

    move-object/from16 v5, v25

    goto/16 :goto_b

    .line 324
    .end local v19    # "reason":Ljava/lang/String;
    .end local v21    # "impu":Ljava/lang/String;
    .end local v22    # "pcscfLog":Ljava/lang/String;
    .end local v25    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v28    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .restart local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .restart local v6    # "impu":Ljava/lang/String;
    .restart local v8    # "reason":Ljava/lang/String;
    .restart local v9    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v11    # "pcscfLog":Ljava/lang/String;
    :cond_20
    move-object/from16 v28, v5

    move-object/from16 v21, v6

    move-object/from16 v17, v7

    move-object/from16 v19, v8

    move-object/from16 v25, v9

    move-object v1, v10

    move-object/from16 v22, v11

    .end local v5    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .end local v6    # "impu":Ljava/lang/String;
    .end local v7    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v8    # "reason":Ljava/lang/String;
    .end local v9    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v11    # "pcscfLog":Ljava/lang/String;
    .restart local v17    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v19    # "reason":Ljava/lang/String;
    .restart local v21    # "impu":Ljava/lang/String;
    .restart local v22    # "pcscfLog":Ljava/lang/String;
    .restart local v25    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .restart local v28    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    invoke-virtual/range {v17 .. v17}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v0

    .line 325
    .local v0, "up":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
    move-object/from16 v2, p2

    if-eqz v2, :cond_21

    .line 326
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setPcscfIp(Ljava/lang/String;)V

    .line 330
    :cond_21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "register: Re-Register with new services="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->RE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    invoke-virtual {v14, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiRequestType(Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;)V

    .line 334
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    move-object/from16 v5, v25

    .end local v25    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .local v5, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v13, v5, v4, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getOwnCapabilities(Lcom/sec/ims/settings/ImsProfile;Ljava/util/Collection;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    .line 336
    .local v3, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v6

    if-eqz v6, :cond_23

    .line 337
    const-string v6, "mmtel-video"

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 338
    sget-object v6, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL_VIDEO:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 339
    sget-object v6, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 340
    iget-object v6, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 341
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getTaskInfo(Lcom/sec/internal/ims/imsservice/RegisterTask;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "createUserAgent: add mmtel, mmtel-video to Capabilities for E-REGI"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 340
    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    goto :goto_9

    .line 343
    :cond_22
    sget-object v6, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_MMTEL:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/options/Capabilities;->getTagFeature(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 344
    iget-object v6, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 345
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getTaskInfo(Lcom/sec/internal/ims/imsservice/RegisterTask;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "createUserAgent : add mmtel to Capabilities for E-REGI"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 344
    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 349
    :cond_23
    :goto_9
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setOwnCapabilities(Lcom/sec/ims/options/Capabilities;)V

    .line 350
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setServiceList(Ljava/util/Set;)V

    .line 351
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getExtImpuList()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setLinkedImpuList(Ljava/util/List;)V

    .line 352
    move-object/from16 v6, v21

    .end local v21    # "impu":Ljava/lang/String;
    .restart local v6    # "impu":Ljava/lang/String;
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setImpu(Ljava/lang/String;)V

    .line 353
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v7

    if-nez v7, :cond_24

    .line 354
    iget-object v7, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mThirdPartyFeatureTags:Ljava/util/List;

    move-object/from16 v8, v17

    .end local v17    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->setThirdPartyFeatureTags(Ljava/util/List;)V

    goto :goto_a

    .line 353
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v17    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_24
    move-object/from16 v8, v17

    .line 358
    .end local v17    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_a
    iget-object v7, v13, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mServiceModuleManager:Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-virtual {v7, v9, v4}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyReRegistering(ILjava/util/Set;)V

    .line 359
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->register()I

    move-object v7, v8

    .line 362
    .end local v0    # "up":Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;
    .end local v3    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .restart local v7    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_b
    invoke-virtual {v13, v5}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->isMdecProfile(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 363
    const-string/jumbo v0, "start p2p in registerInternal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 365
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 366
    .local v0, "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v0, :cond_26

    if-eqz v7, :cond_26

    .line 367
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getImpi()Ljava/lang/String;

    move-result-object v3

    .line 368
    .local v3, "lineId":Ljava/lang/String;
    const-string v8, "@"

    invoke-virtual {v3, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_25

    .line 369
    invoke-virtual {v3, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v3, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 371
    :cond_25
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getInstanceId()Ljava/lang/String;

    move-result-object v8

    .line 372
    .local v8, "deviceId":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "lineId : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "deviceId : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    invoke-virtual {v0, v8, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->startP2p(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    .end local v0    # "vm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .end local v3    # "lineId":Ljava/lang/String;
    .end local v8    # "deviceId":Ljava/lang/String;
    :cond_26
    return-void
.end method

.method protected sendDnsQuery(ILjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JI)V
    .locals 13
    .param p1, "handle"    # I
    .param p2, "intf"    # Ljava/lang/String;
    .param p3, "hostname"    # Ljava/lang/String;
    .param p5, "type"    # Ljava/lang/String;
    .param p6, "transport"    # Ljava/lang/String;
    .param p7, "family"    # Ljava/lang/String;
    .param p8, "netId"    # J
    .param p10, "forceToIpv4"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JI)V"
        }
    .end annotation

    .line 1771
    .local p4, "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendDnsQuery: handle "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ResipRegiMgr"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1772
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v2

    move v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-wide/from16 v10, p8

    move/from16 v12, p10

    invoke-virtual/range {v2 .. v12}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendDnsQuery(ILjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JI)V

    .line 1774
    return-void
.end method

.method public setSilentLogEnabled(Z)V
    .locals 2
    .param p1, "onoff"    # Z

    .line 1576
    const-string v0, "ResipRegiMgr"

    const-string/jumbo v1, "setSilentLogEnabled:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1577
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    .line 1578
    .local v0, "stackIf":Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->setSilentLogEnabled(Z)V

    .line 1579
    return-void
.end method

.method public suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
    .locals 2
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "state"    # Z

    .line 479
    const/4 v0, 0x0

    const/16 v1, 0x97

    invoke-virtual {p0, v1, p2, v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 480
    return-void
.end method

.method protected updateGeolocation(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/gls/LocationInfo;)V
    .locals 2
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "geolocation"    # Lcom/sec/internal/ims/gls/LocationInfo;

    .line 1970
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1971
    const-string v0, "ResipRegiMgr"

    const-string/jumbo v1, "updateGeolocation: ua is null. return"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1972
    return-void

    .line 1975
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1976
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateGeolocation(Lcom/sec/internal/ims/gls/LocationInfo;)V

    .line 1977
    return-void
.end method

.method protected updatePani(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;)V
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "pani"    # Ljava/lang/String;

    .line 1913
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1914
    return-void

    .line 1917
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1918
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1919
    const-string v1, ""

    .line 1920
    .local v1, "plani":Ljava/lang/String;
    const-string v2, "IEEE-802.11"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1921
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 1922
    .local v2, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v4

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4, v2, v5}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getLastPani(ILcom/sec/ims/settings/ImsProfile;Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 1923
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->needCellInfoAge(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1924
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getTimeInPlani(I)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateTimeInPlani(J)V

    .line 1928
    .end local v2    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->setCurPani(Ljava/lang/String;)V

    .line 1929
    invoke-virtual {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->updatePani(Ljava/lang/String;Ljava/lang/String;)V

    .line 1931
    .end local v1    # "plani":Ljava/lang/String;
    :cond_2
    return-void
.end method

.method protected updateRat(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V
    .locals 1
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "network"    # I

    .line 1949
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1950
    return-void

    .line 1953
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1954
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateRat(I)V

    .line 1955
    return-void
.end method

.method protected updateTimeInPlani(ILjava/lang/String;J)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "plani"    # Ljava/lang/String;
    .param p3, "time"    # J

    .line 1935
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getCid(I)I

    move-result v0

    .line 1936
    .local v0, "cid":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v1, p1, p2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isChangedPlani(ILjava/lang/String;)Z

    move-result v1

    .line 1938
    .local v1, "isChanged":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getTimeInPlani(I)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 1939
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1, p3, p4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->setTimeInPlani(IJ)V

    .line 1942
    :cond_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 1943
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPaniGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v2, p1, p3, p4}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->setTimeInPlani(IJ)V

    .line 1944
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateTimeInPlani: plani "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", time "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipRegiMgr"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1946
    :cond_1
    return-void
.end method

.method protected updateVceConfig(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V
    .locals 2
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "config"    # Z

    .line 1959
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 1960
    const-string v0, "ResipRegiMgr"

    const-string/jumbo v1, "updateVceConfig: no pending task, simply return"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1961
    return-void

    .line 1964
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1965
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateVceConfig(Z)V

    .line 1966
    return-void
.end method
