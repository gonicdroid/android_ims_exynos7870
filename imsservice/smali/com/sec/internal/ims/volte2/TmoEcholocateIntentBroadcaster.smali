.class public Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;
.super Landroid/os/Handler;
.source "TmoEcholocateIntentBroadcaster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;
    }
.end annotation


# static fields
.field private static final EVENT_ECHOLOCATE_RECEIVED:I = 0x1

.field private static final EVENT_ECHOLOCATE_REMOVE_CALLID_CACHE:I = 0x3

.field private static final EVENT_ECHOLOCATE_SIP_RECEIVED:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String; = "EcholocateBroadcaster"

.field private static final SIGNATURES:Landroid/content/pm/Signature;


# instance fields
.field private mCallIDList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mICDVResult:Z

.field private mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

.field private mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

.field private final mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private pm:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 112
    new-instance v0, Landroid/content/pm/Signature;

    const-string v1, "308203623082024aa00302010202044df1bf45300d06092a864886f70d01010505003073310b3009060355040613025553310b30090603550408130257413111300f0603550407130842656c6c657675653111300f060355040a1308542d4d6f62696c6531133011060355040b130a546563686e6f6c6f6779311c301a0603550403131350726f64756374205265616c697a6174696f6e301e170d3131303631303036353235335a170d3338313032363036353235335a3073310b3009060355040613025553310b30090603550408130257413111300f0603550407130842656c6c657675653111300f060355040a1308542d4d6f62696c6531133011060355040b130a546563686e6f6c6f6779311c301a0603550403131350726f64756374205265616c697a6174696f6e30820122300d06092a864886f70d01010105000382010f003082010a0282010100c1456176d31c8989df7e0b30569da5c9b782380d3ff28fb48b4a17c8a125f40ba14862518397800f7a1030bf7cc188b9296d84af5cc5dc37752a1ca2c33d654258a3fdd29d19f2a0dd4e24b328b03bfef8c17bb8da11a25fdae10c1e1e288e3c1f47ee47617972382b0854474da1d6b526b9787d9a2f8e00600a4e436bfa790d04a0376fd7bd5c6ee78a6e522bbaa969d63667d17ca8fd90087fcc4acf2a2676d341a8e19dc46beb82bb1990710bd4101df8943ef8a3f2d7cb0bac6677ae69f9f3d25c134c08dfeb82000f44dea4164f90a65e352387fdd203c3479cfb380a2f8af5af3219a726ba9d82d72229a8d32979ce84be52006f4b71fe75011e8e2d090203010001300d06092a864886f70d01010505000382010100188d18ea72a49334736e118e766744489c7a5c47543cc35cc62a8cce35e84dfd426af3595fe55192dcb2a54c594a8d0de064dad96d72969fbc873c7a9fe7e14b11aed16c6d4bf90c1911b7d8a054c0c34c7a58c4a434d46e72f6142b654af24d461089c4633aa21cead0b154efac0aec4d68403c51bceab76c33a819857531c6a459a266f495f810417e9583d71f3f53a533f1e7013007253e9ed3466432a21977837669cff2b6b20612c055ff09b44ca15ca6830cdb289398d290852d3b0204deecbb00292194cc7533e5ae593e0d355883ea8022eb6fe5e807d6c059b3f6d6f637cd4014da425742f21b54ec37c6f55d3f0b8b6ced1cbc09376e8ea023396f"

    invoke-direct {v0, v1}, Landroid/content/pm/Signature;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->SIGNATURES:Landroid/content/pm/Signature;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "module"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 141
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 55
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    .line 57
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    .line 58
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    .line 59
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->pm:Landroid/content/pm/PackageManager;

    .line 61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mICDVResult:Z

    .line 63
    new-instance v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$1;-><init>(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 142
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 143
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->pm:Landroid/content/pm/PackageManager;

    .line 145
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getMiscHandler()Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    .line 146
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 147
    return-void
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;)Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    .line 47
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    return-object p1
.end method

.method private checkICDVerification()Z
    .locals 5

    .line 438
    const/4 v0, -0x1

    .line 439
    .local v0, "ret":I
    new-instance v1, Lcom/sec/icdverification/ICDVerification;

    invoke-direct {v1}, Lcom/sec/icdverification/ICDVerification;-><init>()V

    .line 440
    .local v1, "icdv":Lcom/sec/icdverification/ICDVerification;
    invoke-static {}, Lcom/sec/icdverification/ICDVerification;->check()I

    move-result v0

    .line 442
    const-string v2, "EcholocateBroadcaster"

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 443
    const-string v4, "ICDV OK"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    return v3

    .line 446
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ICDV return error : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    const/4 v2, 0x0

    return v2
.end method

.method private checkPackageSignatureKey()Z
    .locals 9

    .line 457
    const/4 v0, 0x0

    .line 459
    .local v0, "sign":Z
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->pm:Landroid/content/pm/PackageManager;

    const-string v3, "com.tmobile.pr.mytmobile"

    const/16 v4, 0x40

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 462
    .local v2, "signatures":[Landroid/content/pm/Signature;
    if-eqz v2, :cond_3

    .line 463
    array-length v3, v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    move v4, v0

    move v0, v1

    .end local v0    # "sign":Z
    .local v4, "sign":Z
    :goto_0
    if-ge v0, v3, :cond_2

    :try_start_1
    aget-object v5, v2, v0

    .line 464
    .local v5, "signature":Landroid/content/pm/Signature;
    move v6, v1

    .local v6, "i":I
    :goto_1
    array-length v7, v2

    if-ge v6, v7, :cond_1

    .line 465
    aget-object v7, v2, v6

    sget-object v8, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->SIGNATURES:Landroid/content/pm/Signature;

    invoke-virtual {v7, v8}, Landroid/content/pm/Signature;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v7, :cond_0

    .line 466
    const/4 v4, 0x1

    .line 467
    goto :goto_2

    .line 464
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 463
    .end local v5    # "signature":Landroid/content/pm/Signature;
    .end local v6    # "i":I
    :cond_1
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 472
    .end local v2    # "signatures":[Landroid/content/pm/Signature;
    :catch_0
    move-exception v0

    goto :goto_3

    .line 463
    .restart local v2    # "signatures":[Landroid/content/pm/Signature;
    :cond_2
    move v0, v4

    .line 475
    .end local v2    # "signatures":[Landroid/content/pm/Signature;
    .end local v4    # "sign":Z
    .restart local v0    # "sign":Z
    :cond_3
    nop

    .line 476
    return v0

    .line 472
    :catch_1
    move-exception v2

    move v4, v0

    move-object v0, v2

    .line 473
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .restart local v4    # "sign":Z
    :goto_3
    const-string v2, "EcholocateBroadcaster"

    const-string v3, "Package is not installed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    return v1
.end method

.method private checkSecurity()Z
    .locals 1

    .line 452
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mICDVResult:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->checkPackageSignatureKey()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getLteBand(IZ)Ljava/lang/String;
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "isEpdgCall"    # Z

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "ril.lteband"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 481
    .local v0, "band":I
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 482
    .local v1, "strband":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz p2, :cond_1

    .line 483
    :cond_0
    const-string v1, "NA"

    .line 485
    :cond_1
    return-object v1
.end method

.method private getNwStateSignal(IZ)Ljava/lang/String;
    .locals 17
    .param p1, "phoneId"    # I
    .param p2, "isEpdgCall"    # Z

    .line 490
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "ril.signal.param"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 491
    .local v1, "signal":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuffer;

    const-string v4, ""

    invoke-direct {v3, v4}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 492
    .local v3, "resultBuffer":Ljava/lang/StringBuffer;
    const-string v5, "NA"

    .line 493
    .local v5, "rsrp":Ljava/lang/String;
    const-string v6, "NA"

    .line 494
    .local v6, "rsrq":Ljava/lang/String;
    const-string v7, "NA"

    .line 495
    .local v7, "rscp":Ljava/lang/String;
    const-string v8, "NA"

    .line 496
    .local v8, "rssi":Ljava/lang/String;
    const/16 v9, 0xd

    .line 497
    .local v9, "networkType":I
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v10, :cond_0

    .line 498
    invoke-virtual {v10}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v9

    .line 500
    :cond_0
    iget-object v10, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    if-eqz v10, :cond_1

    .line 501
    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getDbm(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    .line 503
    :cond_1
    const-string v10, "NA"

    .line 504
    .local v10, "wifiRssi":Ljava/lang/String;
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    const-string/jumbo v12, "wifi"

    invoke-virtual {v11, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/net/wifi/WifiManager;

    .line 506
    .local v11, "wifiManager":Landroid/net/wifi/WifiManager;
    const/4 v12, 0x3

    const/4 v13, 0x1

    const-string v14, ";"

    if-eqz p2, :cond_3

    .line 507
    if-eqz v11, :cond_2

    .line 508
    invoke-virtual {v11}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v15

    invoke-virtual {v15}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    .line 511
    :cond_2
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    invoke-static {v15, v13}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(Landroid/content/Context;I)I

    move-result v15

    if-ne v15, v12, :cond_3

    .line 513
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 514
    const-string v4, ";NA;NA;NA;NA;NA;NA;"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 515
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 519
    :cond_3
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    const-string v13, ";NA;"

    if-eqz v15, :cond_4

    .line 520
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 521
    invoke-virtual {v3, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 522
    :cond_4
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    if-eqz v15, :cond_7

    .line 523
    invoke-virtual {v15}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getLteRsrp()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 524
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    invoke-virtual {v15}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getLteRsrq()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    .line 525
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    invoke-virtual {v15}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->isGsm()Z

    move-result v15

    if-eqz v15, :cond_6

    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    invoke-virtual {v15}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->isValidSignal()Z

    move-result v15

    if-nez v15, :cond_6

    .line 526
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v15, :cond_5

    .line 527
    const/16 v9, 0x10

    .line 529
    :cond_5
    iget-object v15, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mSignalStrength:Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    invoke-virtual {v15, v9}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getDbm(I)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    .line 531
    :cond_6
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 532
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 536
    :cond_7
    :goto_0
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "signal["

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "]"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v15, "EcholocateBroadcaster"

    invoke-static {v15, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    const-string v12, ","

    invoke-virtual {v1, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 539
    .local v12, "signalStr":[Ljava/lang/String;
    array-length v15, v12

    const-string v0, "NA"

    move-object/from16 v16, v1

    const/4 v1, 0x3

    .end local v1    # "signal":Ljava/lang/String;
    .local v16, "signal":Ljava/lang/String;
    if-lt v15, v1, :cond_e

    .line 540
    const/4 v1, 0x0

    aget-object v15, v12, v1

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    const-string v1, "255"

    if-nez v15, :cond_9

    const/4 v15, 0x0

    aget-object v2, v12, v15

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_1

    .line 541
    :cond_8
    aget-object v2, v12, v15

    goto :goto_2

    :cond_9
    :goto_1
    move-object v2, v0

    .line 540
    :goto_2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 542
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 543
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 548
    const/4 v2, 0x2

    aget-object v15, v12, v2

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_b

    aget-object v15, v12, v2

    invoke-virtual {v1, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_a

    goto :goto_3

    :cond_a
    aget-object v0, v12, v2

    :cond_b
    :goto_3
    aput-object v0, v12, v2

    .line 549
    const/4 v0, 0x1

    aget-object v15, v12, v0

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    aget-object v4, v12, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_4

    .line 550
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v12, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_d
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, v12, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 549
    :goto_5
    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_6

    .line 552
    :cond_e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 553
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 554
    invoke-virtual {v3, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 555
    const-string v0, ";NA;NA;"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 558
    :goto_6
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getPhoneIdFromSessionId(I)I
    .locals 2
    .param p1, "sessionId"    # I

    .line 580
    const/4 v0, 0x0

    .line 581
    .local v0, "phoneId":I
    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    .line 582
    return v0

    .line 584
    :cond_0
    div-int/lit8 v0, p1, 0xa

    .line 585
    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 586
    const/4 v0, 0x0

    .line 588
    :cond_1
    return v0
.end method

.method private getTimeStamp(I)Ljava/lang/String;
    .locals 6
    .param p1, "ms"    # I

    .line 567
    if-nez p1, :cond_0

    .line 568
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 570
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 571
    .local v0, "timestemp":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    int-to-long v4, p1

    sub-long/2addr v2, v4

    .line 572
    .end local v0    # "timestemp":J
    .local v2, "timestemp":J
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private isEpdgConnected()Z
    .locals 2

    .line 562
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    .line 563
    .local v0, "pc":Lcom/sec/internal/ims/imsservice/PdnController;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v1

    return v1
.end method

.method private onEcholocateEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 13
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 200
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->checkSecurity()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 201
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/volte2/data/EcholocateEvent;

    .line 202
    .local v0, "noti":Lcom/sec/internal/ims/volte2/data/EcholocateEvent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent;->getType()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;->signalMsg:Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;

    if-ne v1, v2, :cond_1

    .line 204
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent;->getSignalData()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;

    move-result-object v1

    .line 205
    .local v1, "signalMsg":Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getSessionid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 206
    .local v2, "sessionId":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->isEpdgCall()Z

    move-result v10

    .line 207
    .local v10, "isEpdgCall":Z
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getPhoneIdFromSessionId(I)I

    move-result v11

    .line 208
    .local v11, "phoneId":I
    new-instance v12, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;

    .line 209
    invoke-direct {p0, v11, v10}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getLteBand(IZ)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v11, v10}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getNwStateSignal(IZ)Ljava/lang/String;

    move-result-object v7

    .line 210
    if-eqz v10, :cond_0

    const-string v3, "WFC2"

    goto :goto_0

    :cond_0
    const-string v3, "LTE"

    :goto_0
    move-object v8, v3

    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getTimeStamp(I)Ljava/lang/String;

    move-result-object v9

    move-object v3, v12

    move-object v4, p0

    move-object v5, v1

    invoke-direct/range {v3 .. v9}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;-><init>(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    .local v3, "echoSignallingData":Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;
    const/4 v4, 0x2

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v5, 0x1388

    invoke-virtual {p0, v4, v5, v6}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->sendMessageDelayed(Landroid/os/Message;J)Z

    .end local v1    # "signalMsg":Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;
    .end local v2    # "sessionId":I
    .end local v3    # "echoSignallingData":Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;
    .end local v10    # "isEpdgCall":Z
    .end local v11    # "phoneId":I
    goto :goto_1

    .line 213
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent;->getType()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;->rtpMsg:Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateType;

    if-ne v1, v2, :cond_2

    .line 214
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent;->getRtpData()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;

    move-result-object v1

    .line 215
    .local v1, "rtpMsg":Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->sendTmoEcholocateRTP(Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;)V

    goto :goto_2

    .line 213
    .end local v1    # "rtpMsg":Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;
    :cond_2
    :goto_1
    nop

    .line 217
    .end local v0    # "noti":Lcom/sec/internal/ims/volte2/data/EcholocateEvent;
    :goto_2
    goto :goto_3

    .line 218
    :cond_3
    const-string v0, "EcholocateBroadcaster"

    const-string v1, "Do not broadcast. ICDV or Signature key is wrong"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    :goto_3
    return-void
.end method

.method private sendTmoEcholocateRTP(Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;)V
    .locals 17
    .param p1, "rtpMsg"    # Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;

    .line 351
    move-object/from16 v1, p0

    const/4 v0, 0x0

    .line 352
    .local v0, "dir":Ljava/lang/String;
    const/4 v2, 0x0

    .line 353
    .local v2, "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    const/4 v3, 0x0

    .line 354
    .local v3, "callNumber":Ljava/lang/String;
    const/4 v4, 0x0

    .line 355
    .local v4, "echoAppCallIdListForRTP":Ljava/lang/String;
    const/4 v5, 0x0

    .line 356
    .local v5, "rtpCallId":Ljava/lang/String;
    const-string v6, "LTE"

    .line 358
    .local v6, "nwType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v8, "EcholocateBroadcaster"

    if-eqz v7, :cond_0

    .line 359
    const-string/jumbo v7, "sendTmoEcholocateRTP :: Session Id is NULL"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    return-void

    .line 363
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getDir()Ljava/lang/String;

    move-result-object v7

    .line 365
    .end local v0    # "dir":Ljava/lang/String;
    .local v7, "dir":Ljava/lang/String;
    const-string v0, "DL"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 366
    new-instance v0, Landroid/content/Intent;

    const-string v9, "diagandroid.phone.RTPDLStat"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 367
    .end local v2    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    .local v0, "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getLossrate()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPDownlinkStatusLossRate"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 368
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getDelay()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPDownlinkStatusDelay"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 369
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getJitter()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPDownlinkStatusJitter"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 370
    nop

    .line 371
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getMeasuredperiod()Ljava/lang/String;

    move-result-object v2

    .line 370
    const-string v9, "RTPDownlinkStatusMeasuredPeriod"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object v2, v0

    goto :goto_0

    .line 373
    .end local v0    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    .restart local v2    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v9, "diagandroid.phone.RTPULStat"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 374
    .end local v2    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    .restart local v0    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getLossrate()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPUplinkStatusLossRate"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 375
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getDelay()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPUplinkStatusDelay"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 376
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getJitter()Ljava/lang/String;

    move-result-object v2

    const-string v9, "RTPUplinkStatusJitter"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 377
    nop

    .line 378
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getMeasuredperiod()Ljava/lang/String;

    move-result-object v2

    .line 377
    const-string v9, "RTPUplinkStatusMeasuredPeriod"

    invoke-virtual {v0, v9, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object v2, v0

    .line 380
    .end local v0    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    .restart local v2    # "tmoEchoLocateIntentRTP":Landroid/content/Intent;
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 381
    .local v9, "sessionId":I
    invoke-direct {v1, v9}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getPhoneIdFromSessionId(I)I

    move-result v10

    .line 382
    .local v10, "phoneId":I
    const-string v0, "com.tmobile.pr.mytmobile"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 384
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v11

    .line 385
    .local v11, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v11, :cond_2

    .line 386
    const-string v0, "Can\'t get call num from sessionID"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    return-void

    .line 389
    :cond_2
    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v12

    .line 390
    .local v12, "isEpdgCall":Z
    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->isEpdgCall()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "WFC2"

    goto :goto_1

    :cond_3
    const-string v0, "LTE"

    :goto_1
    move-object v6, v0

    .line 391
    const-string v0, "VoiceAccessNetworkStateType"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 392
    invoke-direct {v1, v10, v12}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getNwStateSignal(IZ)Ljava/lang/String;

    move-result-object v0

    const-string v13, "VoiceAccessNetworkStateSignal"

    invoke-virtual {v2, v13, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 393
    invoke-direct {v1, v10, v12}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getLteBand(IZ)Ljava/lang/String;

    move-result-object v0

    const-string v13, "VoiceAccessNetworkStateBand"

    invoke-virtual {v2, v13, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 395
    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v0

    .line 396
    .end local v3    # "callNumber":Ljava/lang/String;
    .local v0, "callNumber":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 397
    const-string v0, "null"

    move-object v3, v0

    goto :goto_2

    .line 396
    :cond_4
    move-object v3, v0

    .line 399
    .end local v0    # "callNumber":Ljava/lang/String;
    .restart local v3    # "callNumber":Ljava/lang/String;
    :goto_2
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v13, "echolocate_id"

    invoke-static {v0, v13}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 401
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 402
    const-string v0, "EchoAppCallIdListForRTP is empty"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    return-void

    .line 405
    :cond_5
    const-string v0, "\\$"

    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 406
    .local v13, "individualCallIDForRTP":[Ljava/lang/String;
    const/4 v0, 0x0

    move-object v14, v5

    move v5, v0

    .local v5, "i":I
    .local v14, "rtpCallId":Ljava/lang/String;
    :goto_3
    array-length v0, v13

    const-string v15, "]"

    if-ge v5, v0, :cond_7

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v4

    .end local v4    # "echoAppCallIdListForRTP":Ljava/lang/String;
    .local v16, "echoAppCallIdListForRTP":Ljava/lang/String;
    const-string v4, "individualCallIDForRTP["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] : ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v13, v5

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    aget-object v0, v13, v5

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 412
    :try_start_0
    aget-object v0, v13, v5

    const-string v4, ":"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 417
    .end local v14    # "rtpCallId":Ljava/lang/String;
    .local v0, "rtpCallId":Ljava/lang/String;
    move-object v14, v0

    goto :goto_4

    .line 415
    .end local v0    # "rtpCallId":Ljava/lang/String;
    .restart local v14    # "rtpCallId":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 416
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_4

    .line 413
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v0

    .line 414
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    invoke-virtual {v0}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 406
    .end local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :cond_6
    :goto_4
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v4, v16

    goto :goto_3

    .end local v16    # "echoAppCallIdListForRTP":Ljava/lang/String;
    .restart local v4    # "echoAppCallIdListForRTP":Ljava/lang/String;
    :cond_7
    move-object/from16 v16, v4

    .line 422
    .end local v4    # "echoAppCallIdListForRTP":Ljava/lang/String;
    .end local v5    # "i":I
    .end local v13    # "individualCallIDForRTP":[Ljava/lang/String;
    .restart local v16    # "echoAppCallIdListForRTP":Ljava/lang/String;
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 423
    const-string v0, "Can\'t find CallId from cache"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-void

    .line 426
    :cond_8
    const-string v0, "CallNumber"

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 427
    const-string v0, "CallID"

    invoke-virtual {v2, v0, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 428
    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->getTimeStamp(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "oemIntentTimestamp"

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 430
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    const-string v4, "diagandroid.phone.receiveDetailedCallState"

    invoke-virtual {v0, v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 432
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendTmoEcholocateRTP :: dir ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] LossRate ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getLossrate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] Jitter ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getJitter()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] Measuredperiod ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getMeasuredperiod()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] Delay ["

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 434
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateRtpMessage;->getDelay()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 432
    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    return-void
.end method

.method private sendTmoEcholocateSignallingMSG(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;)V
    .locals 25
    .param p1, "echoSignallingData"    # Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;

    .line 223
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->getSignalMsg()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;

    move-result-object v1

    .line 224
    .local v1, "signalMsg":Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;
    new-instance v2, Landroid/content/Intent;

    const-string v3, "diagandroid.phone.imsSignallingMessage"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 226
    .local v2, "tmoEchoLocateIntentSignallingMSG":Landroid/content/Intent;
    const-string v3, "com.tmobile.pr.mytmobile"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 227
    const/4 v3, 0x0

    .line 228
    .local v3, "callNumber":Ljava/lang/String;
    const/4 v4, 0x0

    .line 229
    .local v4, "callId":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getCallId()Ljava/lang/String;

    move-result-object v5

    .line 230
    .local v5, "sipCallId":Ljava/lang/String;
    const-string v6, ""

    .line 231
    .local v6, "peerNumber":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CSeq: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getCseq()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 233
    .local v7, "cseq":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuffer;

    const-string v9, ""

    invoke-direct {v8, v9}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 234
    .local v8, "resultBuffer":Ljava/lang/StringBuffer;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getContents()Ljava/lang/String;

    move-result-object v10

    .line 236
    .local v10, "sdpContents":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 237
    const-string v10, "NA"

    goto :goto_1

    .line 239
    :cond_0
    const-string v11, "\r\n"

    invoke-virtual {v10, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 240
    .local v11, "sdpParse":[Ljava/lang/String;
    const-string v12, ";"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 241
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    array-length v14, v11

    if-ge v13, v14, :cond_3

    .line 242
    aget-object v14, v11, v13

    const-string v15, "c="

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1

    aget-object v14, v11, v13

    const-string v15, "a=rtpmap"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1

    aget-object v14, v11, v13

    .line 243
    const-string v15, "a=recvonly"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1

    aget-object v14, v11, v13

    const-string v15, "a=sendonly"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1

    aget-object v14, v11, v13

    .line 244
    const-string v15, "a=sendrecv"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_2

    .line 245
    :cond_1
    const-string v14, "\""

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    aget-object v15, v11, v13

    invoke-virtual {v8, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 241
    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 248
    .end local v13    # "i":I
    :cond_3
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    .line 250
    .end local v11    # "sdpParse":[Ljava/lang/String;
    :goto_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getSessionid()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 252
    .local v11, "sessionId":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->getNetworkType()Ljava/lang/String;

    move-result-object v12

    const-string v13, "VoiceAccessNetworkStateType"

    invoke-virtual {v2, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->getNetworkBand()Ljava/lang/String;

    move-result-object v12

    const-string v13, "VoiceAccessNetworkStateBand"

    invoke-virtual {v2, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 254
    nop

    .line 255
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->getNetworkSignal()Ljava/lang/String;

    move-result-object v12

    .line 254
    const-string v13, "VoiceAccessNetworkStateSignal"

    invoke-virtual {v2, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 256
    const-string v12, "IMSSignallingMessageCallID"

    invoke-virtual {v2, v12, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 257
    const-string v12, "IMSSignallingCSeq"

    invoke-virtual {v2, v12, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 258
    nop

    .line 259
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getLine1()Ljava/lang/String;

    move-result-object v12

    .line 258
    const-string v13, "IMSSignallingMessageLine1"

    invoke-virtual {v2, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 260
    nop

    .line 261
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getOrigin()Ljava/lang/String;

    move-result-object v12

    .line 260
    const-string v13, "IMSSignallingMessageOrigin"

    invoke-virtual {v2, v13, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    const-string v12, "NA"

    .line 264
    .local v12, "sdpReason":Ljava/lang/String;
    const-string v13, "CANCEL"

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    const-string v15, "BYE"

    if-nez v14, :cond_5

    invoke-virtual {v7, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_4

    goto :goto_2

    :cond_4
    move-object/from16 v16, v3

    goto :goto_5

    .line 265
    :cond_5
    :goto_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getOrigin()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v3

    .end local v3    # "callNumber":Ljava/lang/String;
    .local v16, "callNumber":Ljava/lang/String;
    const-string v3, "SENT"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getLine1()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 266
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getLine1()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 267
    :cond_6
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getReason()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "DeviceReason:Normal"

    goto :goto_3

    .line 268
    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "DeviceReason:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getReason()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3
    move-object v12, v3

    goto :goto_5

    .line 270
    :cond_8
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getReason()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "NA"

    goto :goto_4

    .line 271
    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Reason:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getReason()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_4
    move-object v12, v3

    .line 275
    :goto_5
    const-string v3, "IMSSignallingMessageReason"

    invoke-virtual {v2, v3, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 276
    const-string v3, "IMSSignallingMessageSDP"

    invoke-virtual {v2, v3, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 277
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->getTime()Ljava/lang/String;

    move-result-object v3

    const-string v14, "oemIntentTimestamp"

    invoke-virtual {v2, v14, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v3, v11}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 281
    .local v3, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 282
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v6

    .line 285
    :cond_a
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    move-object/from16 v17, v3

    .end local v3    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .local v17, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    const-string v3, "echolocate_id"

    invoke-static {v14, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 288
    .local v3, "echoAppCallIdList":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v4

    .end local v4    # "callId":Ljava/lang/String;
    .local v18, "callId":Ljava/lang/String;
    const-string v4, " echoAppCallIdList ["

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] peer ["

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 288
    move-object/from16 v19, v8

    .end local v8    # "resultBuffer":Ljava/lang/StringBuffer;
    .local v19, "resultBuffer":Ljava/lang/StringBuffer;
    const-string v8, "EcholocateBroadcaster"

    invoke-static {v8, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-object v14, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v14, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    const/16 v20, 0x0

    move/from16 v21, v11

    .end local v11    # "sessionId":I
    .local v21, "sessionId":I
    const-string v11, ":"

    if-nez v14, :cond_11

    .line 292
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 293
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getOrigin()Ljava/lang/String;

    move-result-object v9

    const-string v14, "RECEIVED"

    invoke-virtual {v9, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getLine1()Ljava/lang/String;

    move-result-object v9

    const-string v14, "INVITE"

    invoke-virtual {v9, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 295
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    .line 296
    .local v22, "nowMillis":J
    invoke-static/range {v22 .. v23}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    .line 297
    .local v9, "id":Ljava/lang/String;
    const/4 v14, 0x4

    move-object/from16 v24, v12

    .end local v12    # "sdpReason":Ljava/lang/String;
    .local v24, "sdpReason":Ljava/lang/String;
    const/16 v12, 0xc

    invoke-virtual {v9, v14, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 298
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "makeCallID id :"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    iget-object v12, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    .end local v9    # "id":Ljava/lang/String;
    .end local v22    # "nowMillis":J
    move-object/from16 v22, v3

    goto/16 :goto_9

    .line 293
    .end local v24    # "sdpReason":Ljava/lang/String;
    .restart local v12    # "sdpReason":Ljava/lang/String;
    :cond_b
    move-object/from16 v24, v12

    .line 301
    .end local v12    # "sdpReason":Ljava/lang/String;
    .restart local v24    # "sdpReason":Ljava/lang/String;
    const-string v4, "Callid is null"

    invoke-static {v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return-void

    .line 305
    .end local v24    # "sdpReason":Ljava/lang/String;
    .restart local v12    # "sdpReason":Ljava/lang/String;
    :cond_c
    move-object/from16 v24, v12

    .end local v12    # "sdpReason":Ljava/lang/String;
    .restart local v24    # "sdpReason":Ljava/lang/String;
    const-string v12, "\\$"

    invoke-virtual {v3, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 307
    .local v12, "individualCallID":[Ljava/lang/String;
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    .line 310
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_6
    array-length v14, v12

    if-ge v9, v14, :cond_d

    .line 311
    aget-object v14, v12, v9

    invoke-virtual {v14, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    aget-object v14, v14, v20

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 312
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v3

    .end local v3    # "echoAppCallIdList":Ljava/lang/String;
    .local v22, "echoAppCallIdList":Ljava/lang/String;
    const-string v3, "Set peerNumber["

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] for CSFB"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v22

    goto :goto_6

    .end local v22    # "echoAppCallIdList":Ljava/lang/String;
    .restart local v3    # "echoAppCallIdList":Ljava/lang/String;
    :cond_d
    move-object/from16 v22, v3

    .end local v3    # "echoAppCallIdList":Ljava/lang/String;
    .restart local v22    # "echoAppCallIdList":Ljava/lang/String;
    goto :goto_7

    .line 307
    .end local v9    # "i":I
    .end local v22    # "echoAppCallIdList":Ljava/lang/String;
    .restart local v3    # "echoAppCallIdList":Ljava/lang/String;
    :cond_e
    move-object/from16 v22, v3

    .line 316
    .end local v3    # "echoAppCallIdList":Ljava/lang/String;
    .restart local v22    # "echoAppCallIdList":Ljava/lang/String;
    :goto_7
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_8
    array-length v9, v12

    if-ge v3, v9, :cond_12

    .line 317
    aget-object v9, v12, v3

    invoke-virtual {v9, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_f

    aget-object v9, v12, v3

    .line 319
    invoke-static {v6}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 318
    invoke-virtual {v9, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_f

    aget-object v9, v12, v3

    .line 321
    invoke-static {v9}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 320
    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 322
    :cond_f
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v9, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    .line 323
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    aget-object v14, v12, v3

    invoke-interface {v9, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 291
    .end local v22    # "echoAppCallIdList":Ljava/lang/String;
    .end local v24    # "sdpReason":Ljava/lang/String;
    .local v3, "echoAppCallIdList":Ljava/lang/String;
    .local v12, "sdpReason":Ljava/lang/String;
    :cond_11
    move-object/from16 v22, v3

    move-object/from16 v24, v12

    .line 329
    .end local v3    # "echoAppCallIdList":Ljava/lang/String;
    .end local v12    # "sdpReason":Ljava/lang/String;
    .restart local v22    # "echoAppCallIdList":Ljava/lang/String;
    .restart local v24    # "sdpReason":Ljava/lang/String;
    :cond_12
    :goto_9
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_15

    .line 330
    iget-object v3, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v20

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 331
    .end local v16    # "callNumber":Ljava/lang/String;
    .local v3, "callNumber":Ljava/lang/String;
    iget-object v9, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v9, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x1

    aget-object v9, v9, v11

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 336
    .end local v18    # "callId":Ljava/lang/String;
    .local v9, "callId":Ljava/lang/String;
    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_13

    invoke-virtual {v7, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 337
    :cond_13
    const/4 v11, 0x3

    invoke-virtual {v0, v11, v5}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v11

    const-wide/16 v12, 0x2710

    invoke-virtual {v0, v11, v12, v13}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 340
    :cond_14
    const-string v11, "CallID"

    invoke-virtual {v2, v11, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 341
    const-string v11, "CallNumber"

    invoke-virtual {v2, v11, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 342
    iget-object v11, v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mContext:Landroid/content/Context;

    const-string v12, "diagandroid.phone.receiveDetailedCallState"

    invoke-virtual {v11, v2, v12}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 345
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "sendTmoEcholocateSignallingMSG :: Origin ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getOrigin()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] Cseq ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getCseq()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] Reason ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getReason()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] callId_IMS ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;->getCallId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "] sdpContents ["

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 345
    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    return-void

    .line 333
    .end local v3    # "callNumber":Ljava/lang/String;
    .end local v9    # "callId":Ljava/lang/String;
    .restart local v16    # "callNumber":Ljava/lang/String;
    .restart local v18    # "callId":Ljava/lang/String;
    :cond_15
    const-string v3, "There is no related call ID"

    invoke-static {v8, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: evt "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EcholocateBroadcaster"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    .line 194
    const-string v0, "This message is not supported"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 181
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 182
    .local v0, "callId":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 183
    const-string v3, "Remove Call id on cache"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 185
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    goto :goto_0

    .line 187
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mCallIDList:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 177
    .end local v0    # "callId":Ljava/lang/String;
    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->sendTmoEcholocateSignallingMSG(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;)V

    .line 178
    goto :goto_0

    .line 173
    :cond_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->onEcholocateEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 174
    nop

    .line 197
    :cond_4
    :goto_0
    return-void
.end method

.method public start()V
    .locals 3

    .line 150
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/MiscHandler;->registerForEcholocateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 151
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    .line 152
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x100

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 155
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->checkICDVerification()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mICDVResult:Z

    .line 156
    const-string v0, "EcholocateBroadcaster"

    const-string/jumbo v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    return-void
.end method

.method public stop()V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/MiscHandler;->unregisterForEcholocateEvent(Landroid/os/Handler;)V

    .line 161
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mICDVResult:Z

    .line 162
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_0

    .line 163
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v1, v2, v0}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 165
    :cond_0
    const-string v0, "EcholocateBroadcaster"

    const-string/jumbo v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    return-void
.end method
