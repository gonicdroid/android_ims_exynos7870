.class public Lcom/sec/internal/ims/imsservice/PdnController;
.super Landroid/os/Handler;
.source "PdnController.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;,
        Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;,
        Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;,
        Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;,
        Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    }
.end annotation


# static fields
.field public static final APN_REQUEST_STARTED:I = 0x1

.field public static final APN_TYPE_NOT_AVAILABLE:I = 0x2

.field private static final DBG:Z

.field private static final EVENT_DEFAULT_NETWORK_CHANGED:I = 0x6e

.field private static final EVENT_EPDG_CONNECTION_CHANGED:I = 0x68

.field private static final EVENT_EPDG_IKEERROR:I = 0x6d

.field private static final EVENT_PDN_DISCONNECTED:I = 0x67

.field private static final EVENT_REQUEST_NETWORK:I = 0x65

.field private static final EVENT_REQUEST_STOP_PDN:I = 0x6b

.field private static final EVENT_STOP_PDN_COMPLETED:I = 0x66

.field private static final EVENT_WIFI_CONNECTED:I = 0x69

.field private static final EVENT_WIFI_DISCONNECTED:I = 0x6a

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_PCSCF_COUNT:I = 0x4


# instance fields
.field private final ECC_IWLAN:Ljava/lang/String;

.field private final PROPERTY_ECC_PATH:Ljava/lang/String;

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultNetworkListener:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mDefaultPhoneId:I

.field private mEPDNintfName:[Ljava/lang/String;

.field private final mEpdgConnection:Lcom/sec/epdg/EpdgManager$ConnectionListener;

.field private final mEpdgHandoverListener:Lcom/sec/epdg/EpdgManager$EpdgListener;

.field protected mEpdgMgr:Lcom/sec/epdg/EpdgManager;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mIsDisconnecting:Z

.field private mNeedCellLocationUpdate:Z

.field private final mNetworkCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;",
            "Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mNetworkStateListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private mNetworkStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingDisconnectedNetworks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingRequests:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/util/Pair<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mPhoneStateListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;",
            ">;"
        }
    .end annotation
.end field

.field private final mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private final mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;

.field private simmanagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 78
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/PdnController;->DBG:Z

    .line 79
    const-class v0, Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;

    .line 1112
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 96
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 98
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    .line 99
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingDisconnectedNetworks:Ljava/util/Set;

    .line 101
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStates:Ljava/util/List;

    .line 108
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateListener:Ljava/util/List;

    .line 115
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mDefaultPhoneId:I

    .line 116
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    .line 117
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNeedCellLocationUpdate:Z

    .line 119
    const-string/jumbo v0, "ril.subtype"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->PROPERTY_ECC_PATH:Ljava/lang/String;

    .line 120
    const-string v0, "IWLAN"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->ECC_IWLAN:Ljava/lang/String;

    .line 155
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->makeEpdgHandoverListener()Lcom/sec/epdg/EpdgManager$EpdgListener;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgHandoverListener:Lcom/sec/epdg/EpdgManager$EpdgListener;

    .line 235
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->makeEpdgConnection()Lcom/sec/epdg/EpdgManager$ConnectionListener;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgConnection:Lcom/sec/epdg/EpdgManager$ConnectionListener;

    .line 789
    new-instance v0, Lcom/sec/internal/ims/imsservice/PdnController$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/PdnController$3;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 803
    new-instance v0, Lcom/sec/internal/ims/imsservice/PdnController$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/PdnController$4;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mDefaultNetworkListener:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1114
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    .line 1115
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    .line 1116
    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 1117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 1119
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    .line 1120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 1121
    .local v0, "phoneCount":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->getEpdgManager(Landroid/content/Context;)Lcom/sec/epdg/EpdgManager;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    .line 1122
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEPDNintfName:[Ljava/lang/String;

    .line 1124
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mDefaultPhoneId:I

    .line 1126
    const/16 v1, 0x11

    .line 1128
    .local v1, "flags":I
    new-instance v2, Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    .line 1129
    new-instance v2, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const/4 v5, 0x1

    const/16 v6, 0xc8

    invoke-direct {v2, v3, v4, v6, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 1130
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1131
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    new-instance v4, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v7

    invoke-direct {v4, v6, v7}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;-><init>(II)V

    .line 1132
    .local v4, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    sget-object v6, Lcom/sec/internal/ims/util/EmcBsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmcBsIndication(Lcom/sec/internal/ims/util/EmcBsIndication;)V

    .line 1133
    sget-object v6, Lcom/sec/internal/ims/util/VoPsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/VoPsIndication;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVopsIndication(Lcom/sec/internal/ims/util/VoPsIndication;)V

    .line 1134
    const-string v6, ""

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setOperatorNumeric(Ljava/lang/String;)V

    .line 1135
    invoke-static {}, Landroid/telephony/CellLocation;->getEmpty()Landroid/telephony/CellLocation;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setCellLocation(Landroid/telephony/CellLocation;)V

    .line 1136
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStates:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1137
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v6

    const-string v7, "DSDS_SI_DDS"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1138
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v7

    if-eq v6, v7, :cond_0

    .line 1139
    sget-object v6, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v7, "do not make PhoneStateListenerInternal with non-DDS slot"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1140
    goto :goto_0

    .line 1143
    :cond_0
    new-instance v6, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v7

    .line 1144
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v8

    invoke-direct {v6, p0, v7, v8}, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;II)V

    .line 1145
    .local v6, "psli":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateListener:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1146
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v8

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v9

    invoke-virtual {v7, v6, v8, v9}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->registerListener(Landroid/telephony/PhoneStateListener;II)V

    .line 1147
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v4    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    .end local v6    # "psli":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    goto :goto_0

    .line 1155
    :cond_1
    new-instance v2, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v2}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 1156
    invoke-virtual {v2, v5}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    const/16 v3, 0xc

    .line 1157
    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    .line 1158
    invoke-virtual {v2}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v2

    .line 1159
    .local v2, "request":Landroid/net/NetworkRequest;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v3, v2, v4}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1160
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mDefaultNetworkListener:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v3, v4}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 1161
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 76
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/PdnController;IZZ)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # I
    .param p2, "x2"    # Z
    .param p3, "x3"    # Z

    .line 76
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->notifyEpdgRequest(IZZ)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/PdnController;)Landroid/net/ConnectivityManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/imsservice/PdnController;)[Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEPDNintfName:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingDisconnectedNetworks:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/PdnController;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # I

    .line 76
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->notifyEpdgIpsecDisconnected(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/epdg/EpdgManager$EpdgListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgHandoverListener:Lcom/sec/epdg/EpdgManager$EpdgListener;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/PdnController;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # I

    .line 76
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isMobileDataConnected(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/imsservice/PdnController;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # Z

    .line 76
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNeedCellLocationUpdate:Z

    return p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/PdnController;IIZI)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Z
    .param p4, "x4"    # I

    .line 76
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/PdnController;->notifyDataConnectionState(IIZI)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/PdnController;II)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->notifySnapshotState(II)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/PdnController;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/PdnController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 76
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    return v0
.end method

.method private getEpdgManager(Landroid/content/Context;)Lcom/sec/epdg/EpdgManager;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 1164
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    if-eqz v0, :cond_0

    .line 1165
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getEpdgManager() : mEpdgMgr is not null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1166
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    return-object v0

    .line 1169
    :cond_0
    if-nez p1, :cond_1

    .line 1170
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getEpdgManager() : context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    const/4 v0, 0x0

    return-object v0

    .line 1174
    :cond_1
    new-instance v0, Lcom/sec/epdg/EpdgManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgConnection:Lcom/sec/epdg/EpdgManager$ConnectionListener;

    invoke-direct {v0, p1, v1}, Lcom/sec/epdg/EpdgManager;-><init>(Landroid/content/Context;Lcom/sec/epdg/EpdgManager$ConnectionListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    .line 1175
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    invoke-virtual {v0}, Lcom/sec/epdg/EpdgManager;->connectService()V

    .line 1177
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    return-object v0
.end method

.method private getNetworkCapability(I)I
    .locals 2
    .param p1, "network"    # I

    .line 1226
    const/16 v0, 0xc

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x5

    if-eq p1, v1, :cond_3

    const/16 v1, 0xb

    if-eq p1, v1, :cond_2

    const/16 v1, 0xf

    if-eq p1, v1, :cond_1

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_0

    .line 1242
    return v0

    .line 1236
    :cond_0
    const/16 v0, 0x9

    return v0

    .line 1239
    :cond_1
    const/16 v0, 0xa

    return v0

    .line 1233
    :cond_2
    const/4 v0, 0x4

    return v0

    .line 1230
    :cond_3
    return v0
.end method

.method private isMobileDataConnected(I)Z
    .locals 9
    .param p1, "phoneId"    # I

    .line 769
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Default Phone Id = :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 770
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_4

    .line 771
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 772
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v2

    .line 773
    .local v2, "netInfo":[Landroid/net/Network;
    array-length v3, v2

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 774
    .local v5, "nw":Landroid/net/Network;
    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 775
    .local v6, "ni":Landroid/net/NetworkInfo;
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    const/16 v8, 0xb

    if-ne v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v7

    if-nez v7, :cond_1

    .line 776
    :cond_0
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 777
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isMobileDataConnected = :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    const/4 v1, 0x1

    return v1

    .line 773
    .end local v5    # "nw":Landroid/net/Network;
    .end local v6    # "ni":Landroid/net/NetworkInfo;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 781
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v4, "No Mobile Data Connected = :"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    return v1

    .line 784
    .end local v0    # "cm":Landroid/net/ConnectivityManager;
    .end local v2    # "netInfo":[Landroid/net/Network;
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v2, " Non DDS SIM = :"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 785
    return v1
.end method

.method private makeEpdgConnection()Lcom/sec/epdg/EpdgManager$ConnectionListener;
    .locals 1

    .line 238
    new-instance v0, Lcom/sec/internal/ims/imsservice/PdnController$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/PdnController$2;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;)V

    return-object v0
.end method

.method private makeEpdgHandoverListener()Lcom/sec/epdg/EpdgManager$EpdgListener;
    .locals 1

    .line 158
    new-instance v0, Lcom/sec/internal/ims/imsservice/PdnController$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/PdnController$1;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;)V

    return-object v0
.end method

.method private notifyDataConnectionState(IIZI)V
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "dataRegState"    # I
    .param p3, "needNotify"    # Z
    .param p4, "phoneId"    # I

    .line 2052
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyDataConnectionState"

    invoke-static {v0, p4, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2054
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    .line 2055
    .local v0, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez v0, :cond_0

    .line 2056
    return-void

    .line 2059
    :cond_0
    const/16 v1, 0xd

    if-ne p1, v1, :cond_1

    .line 2060
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "initialize PendedEPDGWeakSignal flag"

    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2061
    const/4 v1, 0x0

    invoke-virtual {p0, p4, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 2064
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dataNetType ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] => ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "], dataRegState ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2065
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] => ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2064
    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2068
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x12

    if-eq p1, v1, :cond_2

    .line 2069
    invoke-static {p4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_2

    .line 2072
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "EPDG connected. Skip onDataConnectionStateChanged."

    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2073
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataNetworkType(I)V

    .line 2074
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataRegState(I)V

    .line 2077
    :cond_2
    if-nez p3, :cond_3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v1

    if-ne p1, v1, :cond_3

    .line 2078
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v1

    if-eq p2, v1, :cond_5

    .line 2079
    :cond_3
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataNetworkType(I)V

    .line 2080
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataRegState(I)V

    .line 2082
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v1

    .line 2083
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 2084
    .local v3, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    sget-object v4, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v5, "notifyingDataConnectionStateChanged:"

    invoke-static {v4, p4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2085
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v4

    .line 2086
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v4

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v5

    .line 2085
    invoke-interface {v3, v4, v5, p4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 2087
    .end local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_0

    .line 2088
    :cond_4
    monitor-exit v1

    .line 2090
    :cond_5
    return-void

    .line 2088
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method private notifyEpdgIpsecDisconnected(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 2010
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyEpdgIpsecDisconnected:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2011
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 2012
    .local v1, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-interface {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgIpsecDisconnected(I)V

    .line 2013
    .end local v1    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_0

    .line 2014
    :cond_0
    return-void
.end method

.method private notifyEpdgRequest(IZZ)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "cdmaAvailablity"    # Z
    .param p3, "isRegisterRequest"    # Z

    .line 1999
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyEpdgRequest:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2000
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 2001
    .local v1, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    if-eqz p3, :cond_0

    .line 2002
    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgRegisterRequested(IZ)V

    goto :goto_1

    .line 2004
    :cond_0
    invoke-interface {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgDeregisterRequested(I)V

    .line 2006
    .end local v1    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    :goto_1
    goto :goto_0

    .line 2007
    :cond_1
    return-void
.end method

.method private notifySnapshotState(II)V
    .locals 9
    .param p1, "snapshotState"    # I
    .param p2, "phoneId"    # I

    .line 2017
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2018
    return-void

    .line 2020
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifySnapshotState: snapshotState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " old="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2021
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getSnapshotState()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2020
    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2022
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getSnapshotState()I

    move-result v0

    if-eq v0, p1, :cond_6

    .line 2023
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setSnapshotState(I)V

    .line 2025
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getSnapshotState()I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/ServiceStateExt;->SNAPSHOT_STATUS_ACTIVATED:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2027
    .local v0, "suspendedBySnapshot":Z
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v1

    .line 2028
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 2029
    .local v4, "listener":Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 2031
    .local v5, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1800(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v6

    if-eq v6, p2, :cond_2

    .line 2032
    sget-object v6, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "callback.mPhoneId: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1800(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " skipped"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, p2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2033
    goto :goto_1

    .line 2036
    :cond_2
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v6

    if-ne v6, v2, :cond_3

    .line 2037
    goto :goto_1

    .line 2040
    :cond_3
    if-eqz v0, :cond_4

    .line 2041
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v6

    invoke-interface {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onSuspendedBySnapshot(I)V

    goto :goto_2

    .line 2043
    :cond_4
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v6

    invoke-interface {v4, v6}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onResumedBySnapshot(I)V

    .line 2045
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
    .end local v5    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :goto_2
    goto :goto_1

    .line 2046
    :cond_5
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 2048
    .end local v0    # "suspendedBySnapshot":Z
    :cond_6
    :goto_3
    return-void
.end method

.method private onDefaultNetworkChanged()V
    .locals 6

    .line 1629
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDefaultNetworkChanged:"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1630
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v0

    .line 1631
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDualIMS()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1632
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1633
    .local v2, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1634
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v5

    invoke-interface {v2, v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDefaultNetworkStateChanged(I)V

    .line 1635
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_1

    .line 1636
    .end local v2    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    :cond_0
    goto :goto_0

    :cond_1
    goto :goto_3

    .line 1638
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1639
    .restart local v2    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDefaultNetworkStateChanged(I)V

    .line 1640
    .end local v2    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_2

    .line 1642
    :cond_3
    :goto_3
    monitor-exit v0

    .line 1643
    return-void

    .line 1642
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private onEpdgConnected(ILjava/lang/String;Z)V
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "apnType"    # Ljava/lang/String;
    .param p3, "connected"    # Z

    .line 1512
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    .line 1513
    .local v0, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EpdgEvent onEpdgConnected: apnType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " connected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mIsEpdgConnected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1514
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1513
    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1516
    const-string v1, "ims"

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1520
    const/4 v1, 0x0

    .line 1521
    .local v1, "existCallBack":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1522
    .local v3, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v4

    const/16 v5, 0xb

    if-ne v4, v5, :cond_0

    .line 1523
    const/4 v1, 0x1

    .line 1525
    .end local v3    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :cond_0
    goto :goto_0

    .line 1527
    :cond_1
    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 1528
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v4, "EpdgEvent onEpdgConnected: skip epdg connected message."

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1529
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 1530
    return-void

    .line 1533
    :cond_2
    const/16 v3, 0x12

    if-eqz p3, :cond_5

    .line 1535
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EpdgEvent onEpdgConnected(L2W): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1536
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1537
    return-void

    .line 1539
    :cond_3
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 1540
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v4

    .line 1541
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1542
    .local v6, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-interface {v6, v3, v2, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1544
    invoke-interface {v6, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgConnected(I)V

    .line 1545
    .end local v6    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_1

    .line 1546
    :cond_4
    monitor-exit v4

    goto/16 :goto_3

    :catchall_0
    move-exception v2

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 1549
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EpdgEvent onEpdgConnected(W2L): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1550
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v4

    if-nez v4, :cond_6

    .line 1551
    return-void

    .line 1553
    :cond_6
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 1555
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EpdgEvent onEpdgConnected(false): dataRat ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "], mobileDataRat ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1556
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getMobileDataNetworkType()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "], voiceRat ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1557
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceNetworkType()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1555
    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1559
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v2

    .line 1560
    .local v2, "targetMobileRat":I
    if-ne v2, v3, :cond_7

    .line 1561
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getMobileDataNetworkType()I

    move-result v2

    .line 1564
    :cond_7
    nop

    .line 1568
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v3

    .line 1569
    :try_start_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1570
    .local v5, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v6

    invoke-interface {v5, v2, v6, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1572
    invoke-interface {v5, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onEpdgDisconnected(I)V

    .line 1573
    .end local v5    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_2

    .line 1574
    :cond_8
    monitor-exit v3

    .line 1576
    .end local v2    # "targetMobileRat":I
    :goto_3
    return-void

    .line 1574
    .restart local v2    # "targetMobileRat":I
    :catchall_1
    move-exception v4

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v4

    .line 1517
    .end local v1    # "existCallBack":Z
    .end local v2    # "targetMobileRat":I
    :cond_9
    return-void
.end method

.method private onEpdgIkeError(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1504
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v0

    .line 1505
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1506
    .local v2, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-interface {v2, p1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onIKEAuthFAilure(I)V

    .line 1507
    .end local v2    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    goto :goto_0

    .line 1508
    :cond_0
    monitor-exit v0

    .line 1509
    return-void

    .line 1508
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private onPdnDisconnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V
    .locals 4
    .param p1, "networkType"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1487
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPdnDisconnected: networkType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1488
    const/4 v0, 0x0

    const/16 v1, 0xf

    if-ne p1, v1, :cond_0

    .line 1489
    move-object v1, p2

    check-cast v1, Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 1490
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEPDNintfName:[Ljava/lang/String;

    aput-object v0, v2, v1

    .line 1492
    .end local v1    # "phoneId":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingDisconnectedNetworks:Ljava/util/Set;

    monitor-enter v1

    .line 1493
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingDisconnectedNetworks:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1494
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1495
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1496
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v1

    invoke-interface {p2, p1, v1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onDisconnected(IZ)V

    .line 1497
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1498
    .local v1, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    new-instance v2, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;-><init>()V

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1702(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    .line 1499
    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1602(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;Landroid/net/Network;)Landroid/net/Network;

    .line 1501
    .end local v1    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :cond_1
    return-void

    .line 1494
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private onStopPdnCompleted()V
    .locals 6

    .line 1475
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    monitor-enter v0

    .line 1476
    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    .line 1479
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 1480
    .local v2, "p":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-direct {p0, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->requestNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V

    .line 1481
    .end local v2    # "p":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;>;"
    goto :goto_0

    .line 1482
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 1483
    monitor-exit v0

    .line 1484
    return-void

    .line 1483
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private onWifiConnected()V
    .locals 9

    .line 1579
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onWifiConnected:"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1580
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v0

    .line 1581
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDualIMS()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 1582
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1583
    .local v3, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1584
    .local v5, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v6

    .line 1585
    .local v6, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez v6, :cond_0

    .line 1586
    goto :goto_1

    .line 1588
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v7

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-interface {v3, v7, v2, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1589
    .end local v5    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v6    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    goto :goto_1

    .line 1590
    .end local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    :cond_1
    goto :goto_0

    :cond_2
    goto :goto_3

    .line 1592
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1593
    .restart local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v4

    .line 1594
    .local v4, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez v4, :cond_4

    .line 1595
    goto :goto_2

    .line 1597
    :cond_4
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v5

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v6

    invoke-interface {v3, v5, v2, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1598
    .end local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    .end local v4    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    goto :goto_2

    .line 1600
    :cond_5
    :goto_3
    monitor-exit v0

    .line 1601
    return-void

    .line 1600
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private onWifiDisconnected()V
    .locals 9

    .line 1604
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onWifiDisConnected:"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1605
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    monitor-enter v0

    .line 1606
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDualIMS()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 1607
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1608
    .local v3, "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->simmanagers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1609
    .local v5, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v6

    .line 1610
    .local v6, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez v6, :cond_0

    .line 1611
    goto :goto_1

    .line 1613
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v7

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-interface {v3, v7, v2, v8}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1614
    .end local v5    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v6    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    goto :goto_1

    .line 1615
    .end local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    :cond_1
    goto :goto_0

    :cond_2
    goto :goto_3

    .line 1617
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1618
    .restart local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v4

    .line 1619
    .local v4, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-nez v4, :cond_4

    .line 1620
    goto :goto_2

    .line 1622
    :cond_4
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v5

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v6

    invoke-interface {v3, v5, v2, v6}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;->onDataConnectionStateChanged(IZI)V

    .line 1623
    .end local v3    # "listener":Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
    .end local v4    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    goto :goto_2

    .line 1625
    :cond_5
    :goto_3
    monitor-exit v0

    .line 1626
    return-void

    .line 1625
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private requestNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V
    .locals 11
    .param p1, "networkType"    # I
    .param p2, "phoneId"    # I
    .param p3, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1325
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1326
    .local v0, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestNetwork: networkType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", isConnected "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callback is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1327
    if-eqz v0, :cond_0

    const-string v3, "exist"

    goto :goto_0

    :cond_0
    const-string v3, "null"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1326
    invoke-virtual {v1, p2, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1328
    if-eqz v0, :cond_3

    .line 1329
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v1

    if-eq v1, p1, :cond_1

    .line 1330
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Already registered callback type "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1332
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1333
    :catch_0
    move-exception v1

    .line 1334
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_1
    goto :goto_2

    .line 1337
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Already registered callback with same type."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    invoke-virtual {p0, p1, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1341
    new-instance v1, Lcom/sec/internal/ims/imsservice/PdnController$5;

    invoke-direct {v1, p0, p3, p1, v0}, Lcom/sec/internal/ims/imsservice/PdnController$5;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;ILcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)V

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->post(Ljava/lang/Runnable;)Z

    .line 1350
    :cond_2
    return-void

    .line 1354
    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    monitor-enter v1

    .line 1355
    :try_start_1
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    if-eqz v2, :cond_4

    .line 1356
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Wait until ongoing stop request done."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-static {v3, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1360
    monitor-exit v1

    return-void

    .line 1362
    :cond_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1364
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_5

    .line 1365
    move v3, v2

    goto :goto_3

    :cond_5
    move v3, v1

    .line 1366
    .local v3, "transport":I
    :goto_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkCapability(I)I

    move-result v4

    .line 1368
    .local v4, "capability":I
    sget-object v5, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "startPdnConnectivity: transport "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " capability "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1371
    sget-object v5, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "requestNetwork:"

    invoke-static {v5, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1373
    new-instance v5, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v5}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 1375
    .local v5, "builder":Landroid/net/NetworkRequest$Builder;
    invoke-virtual {v5, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 1377
    if-nez v3, :cond_8

    .line 1378
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    .line 1379
    .local v6, "subId":I
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v7

    .line 1380
    .local v7, "config":Ljava/lang/String;
    const-string v8, "DSDS_DI"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 1381
    const-string v8, "DSDA_DI"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 1382
    const-string v8, "DSDS_SI_DDS"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    sget v8, Lcom/sec/ims/extensions/ConnectivityManagerExt;->TYPE_MOBILE_XCAP:I

    if-ne p1, v8, :cond_7

    :cond_6
    move v1, v2

    .line 1383
    .local v1, "isSpecifierNeeded":Z
    :cond_7
    if-lez v6, :cond_8

    if-eqz v1, :cond_8

    .line 1384
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;

    .line 1388
    .end local v1    # "isSpecifierNeeded":Z
    .end local v6    # "subId":I
    .end local v7    # "config":Ljava/lang/String;
    :cond_8
    invoke-virtual {v5}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 1390
    .local v1, "request":Landroid/net/NetworkRequest;
    new-instance v6, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    invoke-direct {v6, p0, p1, p3, p2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;I)V

    .line 1391
    .local v6, "nc":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v7, p3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1393
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setLastRequestedNetworkType()V

    .line 1396
    if-eq p1, v2, :cond_9

    if-eqz p1, :cond_9

    .line 1398
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v1, v6}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    goto :goto_4

    .line 1400
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v1, v6}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/net/ConnectivityManager$TooManyRequestsException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1415
    :goto_4
    goto :goto_6

    .line 1402
    :catch_1
    move-exception v2

    .line 1403
    .local v2, "e":Ljava/lang/RuntimeException;
    sget-object v7, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1404
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v7, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1406
    nop

    .line 1407
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v7

    .line 1408
    .local v7, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-eqz v7, :cond_b

    .line 1409
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1410
    .local v9, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v10

    if-ne v10, p1, :cond_a

    .line 1411
    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 1413
    .end local v9    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_a
    goto :goto_5

    .line 1416
    .end local v2    # "e":Ljava/lang/RuntimeException;
    .end local v7    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_b
    :goto_6
    return-void

    .line 1362
    .end local v1    # "request":Landroid/net/NetworkRequest;
    .end local v3    # "transport":I
    .end local v4    # "capability":I
    .end local v5    # "builder":Landroid/net/NetworkRequest$Builder;
    .end local v6    # "nc":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :catchall_0
    move-exception v2

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v2
.end method

.method private requestStopNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V
    .locals 9
    .param p1, "network"    # I
    .param p2, "phoneId"    # I
    .param p3, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1419
    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    .line 1420
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEPDNintfName:[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, p2

    .line 1423
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    monitor-enter v1

    .line 1425
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    invoke-static {v2, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    .line 1426
    .local v2, "request":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPendingRequests:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1427
    nop

    .end local v2    # "request":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;>;"
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1429
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v2

    .line 1430
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager$NetworkCallback;

    .line 1431
    .local v1, "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestStopNetwork: network "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", callback is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1432
    if-eqz v1, :cond_1

    const-string v5, "exist"

    goto :goto_0

    :cond_1
    const-string v5, "null"

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1431
    invoke-virtual {v3, p2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1433
    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 1434
    invoke-interface {p3, p1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onResumed(I)V

    .line 1435
    invoke-interface {p3, p1}, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;->onResumedBySnapshot(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1437
    :try_start_2
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v4, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1440
    goto :goto_1

    .line 1438
    :catch_0
    move-exception v4

    .line 1439
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    :try_start_3
    sget-object v5, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/IllegalArgumentException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v4, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1448
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    .line 1449
    const/16 v4, 0x66

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->removeMessages(I)V

    .line 1450
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v5

    .line 1451
    .local v5, "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v7, 0x3e8

    invoke-virtual {v5, v6, v4, v7, v8}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 1453
    .end local v5    # "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    goto :goto_2

    .line 1454
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "requestStopNetwork: callback not found"

    invoke-static {v4, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1456
    .end local v1    # "callback":Landroid/net/ConnectivityManager$NetworkCallback;
    :goto_2
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1457
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 1458
    .local v1, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    const/16 v2, 0xb

    const/4 v4, 0x0

    if-ne p1, v2, :cond_3

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1461
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgConnected(Z)V

    .line 1462
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v0

    const/16 v2, 0x12

    if-eq v0, v2, :cond_4

    .line 1464
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v0

    .line 1465
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v2

    .line 1464
    invoke-direct {p0, v0, v2, v3, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->notifyDataConnectionState(IIZI)V

    goto :goto_3

    .line 1468
    :cond_3
    if-ne p1, v0, :cond_4

    .line 1469
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyEpdgConnected()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1470
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEmergencyEpdgConnected(Z)V

    .line 1472
    :cond_4
    :goto_3
    return-void

    .line 1456
    .end local v1    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    .line 1427
    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method


# virtual methods
.method public dump()V
    .locals 3

    .line 2112
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2113
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2114
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "State: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2115
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "History of PdnController:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2116
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 2118
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2119
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2120
    return-void
.end method

.method public filterAddresses(Ljava/lang/Iterable;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/net/InetAddress;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 1669
    .local p1, "inetAddresses":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/net/InetAddress;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1670
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    if-eqz p1, :cond_4

    .line 1671
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 1672
    .local v2, "inetAddress":Ljava/net/InetAddress;
    sget-boolean v3, Lcom/sec/internal/ims/imsservice/PdnController;->DBG:Z

    if-eqz v3, :cond_0

    .line 1673
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getIpAddressList: inetAddress: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1676
    :cond_0
    if-eqz v2, :cond_3

    .line 1677
    invoke-virtual {v2}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1678
    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1679
    sget-boolean v3, Lcom/sec/internal/ims/imsservice/PdnController;->DBG:Z

    if-eqz v3, :cond_1

    .line 1680
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getIpAddressList:  inetAddress IP:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1681
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1680
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1684
    :cond_1
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 1685
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1686
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1689
    .end local v2    # "inetAddress":Ljava/net/InetAddress;
    :cond_3
    goto :goto_0

    .line 1692
    :cond_4
    return-object v0
.end method

.method public getCellLocation(IZ)Landroid/telephony/CellLocation;
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "forceSync"    # Z

    .line 345
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v0

    .line 346
    .local v0, "cl":Landroid/telephony/CellLocation;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/telephony/CellLocation;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    if-nez p2, :cond_0

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNeedCellLocationUpdate:Z

    if-eqz v1, :cond_1

    .line 347
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v1

    .line 348
    .local v1, "subId":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCellLocationBySubId(I)Landroid/telephony/CellLocation;

    move-result-object v0

    .line 349
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get latest celllocation and store, subId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 350
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setCellLocation(Landroid/telephony/CellLocation;)V

    .line 351
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNeedCellLocationUpdate:Z

    .line 354
    .end local v1    # "subId":I
    :cond_1
    return-object v0
.end method

.method public getDataRegState(I)I
    .locals 1
    .param p1, "phoneId"    # I

    .line 329
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v0

    return v0
.end method

.method public getDefaultNetworkBearer()I
    .locals 7

    .line 2132
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 2133
    .local v0, "activeNetwork":Landroid/net/Network;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 2134
    .local v1, "activeNetworkInfo":Landroid/net/NetworkInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 2135
    .local v2, "nc":Landroid/net/NetworkCapabilities;
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 2136
    .local v5, "isConnected":Z
    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 2137
    const/16 v6, 0xc

    invoke-virtual {v2, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0x10

    .line 2138
    invoke-virtual {v2, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_1

    if-eqz v5, :cond_1

    .line 2140
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getDefaultNetworkBearer: CELLULAR"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2141
    return v4

    .line 2144
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getDefaultNetworkBearer: WIFI"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2145
    return v3
.end method

.method public getDnsServers(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Ljava/util/List;
    .locals 9
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1904
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v0

    .line 1905
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1906
    .local v1, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    if-eqz v1, :cond_3

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1907
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getDnsServers()Ljava/util/List;

    move-result-object v2

    .line 1908
    .local v2, "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1909
    .local v3, "dnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1910
    .local v4, "ipv4DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1911
    .local v5, "ipv6DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_2

    .line 1912
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/net/InetAddress;

    .line 1913
    .local v7, "dns":Ljava/net/InetAddress;
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1914
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1915
    :cond_0
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1916
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1917
    .end local v7    # "dns":Ljava/net/InetAddress;
    :cond_1
    :goto_1
    goto :goto_0

    .line 1920
    :cond_2
    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1921
    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1923
    monitor-exit v0

    return-object v3

    .line 1925
    .end local v1    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    .end local v2    # "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    .end local v3    # "dnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "ipv4DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "ipv6DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    monitor-exit v0

    .line 1927
    const/4 v0, 0x0

    return-object v0

    .line 1925
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getDnsServersByNetType(I)Ljava/util/List;
    .locals 9
    .param p1, "networkType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1931
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 1932
    .local v0, "network":Landroid/net/Network;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v1

    .line 1933
    .local v1, "linkProperties":Landroid/net/LinkProperties;
    if-eqz v1, :cond_3

    .line 1934
    invoke-virtual {v1}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v2

    .line 1935
    .local v2, "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1936
    .local v3, "dnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1937
    .local v4, "ipv4DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1938
    .local v5, "ipv6DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_2

    .line 1939
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/net/InetAddress;

    .line 1940
    .local v7, "dns":Ljava/net/InetAddress;
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1941
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1942
    :cond_0
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1943
    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1944
    .end local v7    # "dns":Ljava/net/InetAddress;
    :cond_1
    :goto_1
    goto :goto_0

    .line 1947
    :cond_2
    invoke-interface {v3, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1948
    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1949
    return-object v3

    .line 1951
    .end local v2    # "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    .end local v3    # "dnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "ipv4DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "ipv6DnsServerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    const/4 v2, 0x0

    return-object v2
.end method

.method public getEmcBsIndication(I)Lcom/sec/internal/ims/util/EmcBsIndication;
    .locals 1
    .param p1, "phoneId"    # I

    .line 341
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getEmcBsIndication()Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v0

    return-object v0
.end method

.method public getInterfaceName(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Ljava/lang/String;
    .locals 3
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1890
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v0

    .line 1891
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1892
    .local v1, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1893
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    .line 1894
    .local v2, "intfName":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 1895
    monitor-exit v0

    return-object v2

    .line 1898
    .end local v1    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    .end local v2    # "intfName":Ljava/lang/String;
    :cond_0
    monitor-exit v0

    .line 1900
    const/4 v0, 0x0

    return-object v0

    .line 1898
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getIntfNameByNetType(I)Ljava/lang/String;
    .locals 3
    .param p1, "networkType"    # I

    .line 1955
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 1956
    .local v0, "network":Landroid/net/Network;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v1

    .line 1957
    .local v1, "linkProperties":Landroid/net/LinkProperties;
    if-eqz v1, :cond_0

    .line 1958
    invoke-virtual {v1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    .line 1959
    .local v2, "intfname":Ljava/lang/String;
    return-object v2

    .line 1961
    .end local v2    # "intfname":Ljava/lang/String;
    :cond_0
    const/4 v2, 0x0

    return-object v2
.end method

.method public getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    .locals 2
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1801
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1802
    .local v0, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    if-eqz v0, :cond_0

    .line 1803
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    return-object v1

    .line 1806
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getMaxPcscfCount()I
    .locals 1

    .line 1995
    const/4 v0, 0x4

    return v0
.end method

.method public getMobileDataRegState(I)I
    .locals 1
    .param p1, "phoneId"    # I

    .line 333
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getMobileDataRegState()I

    move-result v0

    return v0
.end method

.method public getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    .locals 3
    .param p1, "phoneId"    # I

    .line 366
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    .line 367
    .local v1, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getSimSlot()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 368
    return-object v1

    .line 370
    .end local v1    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :cond_0
    goto :goto_0

    .line 371
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "NetworkState is not exist. Return null.."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 372
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOperatorNumeric(I)Ljava/lang/String;
    .locals 1
    .param p1, "phoneId"    # I

    .line 358
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPhoneStateListener(I)Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    .locals 3
    .param p1, "phoneId"    # I

    .line 1278
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;

    .line 1279
    .local v1, "psli":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;->getInternalSimSlot()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 1280
    return-object v1

    .line 1282
    .end local v1    # "psli":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    :cond_0
    goto :goto_0

    .line 1283
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getPhoneStateListener: psli is not exist."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1284
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVoiceNetworkType(I)I
    .locals 1
    .param p1, "phoneId"    # I

    .line 321
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceNetworkType()I

    move-result v0

    return v0
.end method

.method public getVoiceRegState(I)I
    .locals 1
    .param p1, "phoneId"    # I

    .line 325
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVoiceRegState()I

    move-result v0

    return v0
.end method

.method public getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;
    .locals 1
    .param p1, "phoneId"    # I

    .line 305
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVopsIndication()Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 1182
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: what "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 1217
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->onDefaultNetworkChanged()V

    .line 1218
    goto :goto_1

    .line 1213
    :pswitch_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->onEpdgIkeError(I)V

    .line 1214
    goto :goto_1

    .line 1189
    :pswitch_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->requestStopNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V

    .line 1190
    goto :goto_1

    .line 1209
    :pswitch_4
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->onWifiDisconnected()V

    .line 1210
    goto :goto_1

    .line 1205
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->onWifiConnected()V

    .line 1206
    goto :goto_1

    .line 1201
    :pswitch_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget v2, p1, Landroid/os/Message;->arg2:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-direct {p0, v0, v1, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->onEpdgConnected(ILjava/lang/String;Z)V

    .line 1202
    goto :goto_1

    .line 1197
    :pswitch_7
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->onPdnDisconnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V

    .line 1198
    goto :goto_1

    .line 1193
    :pswitch_8
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->onStopPdnCompleted()V

    .line 1194
    goto :goto_1

    .line 1185
    :pswitch_9
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->requestNetwork(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)V

    .line 1186
    nop

    .line 1223
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public hasEmergencyServiceOnly(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 300
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 301
    .local v0, "subId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataServiceState(I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1751
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0xf

    if-ne p1, v2, :cond_1

    .line 1753
    move-object v2, p2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 1754
    .local v2, "phoneId":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEPDNintfName:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    .line 1757
    .end local v2    # "phoneId":I
    :cond_1
    const/4 v2, 0x0

    .line 1759
    .local v2, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v3

    .line 1760
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1761
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isConnected: No callback exists"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1762
    monitor-exit v3

    return v1

    .line 1764
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v4, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    move-object v2, v4

    .line 1765
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1767
    if-eqz v2, :cond_a

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1600(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Landroid/net/Network;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1500(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)I

    move-result v3

    if-eq v3, p1, :cond_3

    goto/16 :goto_3

    .line 1771
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->isDisconnectRequested()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1772
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Disconnect msg is in queue for networkType ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1773
    return v1

    .line 1776
    :cond_4
    if-eqz p1, :cond_9

    if-ne p1, v0, :cond_5

    goto :goto_2

    .line 1786
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1600(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Landroid/net/Network;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v3

    .line 1788
    .local v3, "networkInfo":Landroid/net/NetworkInfo;
    if-nez v3, :cond_6

    .line 1789
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to find NetworkInfo for networkType ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1790
    return v1

    .line 1793
    :cond_6
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v4

    sget-object v5, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    if-eq v4, v5, :cond_8

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isSuspended(Landroid/net/NetworkInfo;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    :cond_7
    move v0, v1

    .line 1795
    .local v0, "connected":Z
    :cond_8
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isConnected  ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "] networktype ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1797
    return v0

    .line 1780
    .end local v0    # "connected":Z
    .end local v3    # "networkInfo":Landroid/net/NetworkInfo;
    :cond_9
    :goto_2
    nop

    .line 1781
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->access$1700(Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v0, v1

    .line 1782
    .restart local v0    # "connected":Z
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isConnected  ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] networktype ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1783
    return v0

    .line 1768
    .end local v0    # "connected":Z
    :cond_a
    :goto_3
    return v1

    .line 1765
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public isDataConnectedState(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 317
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataConnectedState()Z

    move-result v0

    return v0
.end method

.method public isDataRoaming(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 313
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataRoaming()Z

    move-result v0

    return v0
.end method

.method public isEmergencyEpdgConnected(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 1869
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyEpdgConnected()Z

    move-result v0

    return v0
.end method

.method public isEpdgAvailable(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 1865
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgAVailable()Z

    move-result v0

    return v0
.end method

.method public isEpdgConnected(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 1861
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v0

    return v0
.end method

.method public isEpsOnlyReg(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 295
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    .line 296
    .local v0, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPsOnlyReg()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isInternationalRoaming(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 362
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isInternationalRoaming()Z

    move-result v0

    return v0
.end method

.method public isNetworkAvailable(III)Z
    .locals 8
    .param p1, "network"    # I
    .param p2, "pdn"    # I
    .param p3, "phoneId"    # I

    .line 1965
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isNetworkAvailable: "

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1966
    const/4 v0, 0x1

    const/16 v1, 0xf

    if-eq p2, v1, :cond_6

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    goto/16 :goto_2

    .line 1971
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1, p2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 1972
    .local v1, "ni":Landroid/net/NetworkInfo;
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v2

    .line 1973
    .local v2, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 1974
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v4, "NetworkInfo is not exist. return false.."

    invoke-static {v0, p3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1975
    return v3

    .line 1977
    :cond_1
    const/16 v4, 0x12

    if-ne p1, v4, :cond_4

    if-eq p2, v0, :cond_4

    .line 1979
    sget-object v5, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isEpdgConnected : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", getDataNetworkType(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1981
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", ni.isAvailable(): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1979
    invoke-static {v5, p3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1982
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1983
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v5

    if-ne v5, v4, :cond_3

    .line 1984
    :cond_2
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    move v0, v3

    .line 1982
    :goto_0
    return v0

    .line 1986
    :cond_4
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getAirplaneModeStatus(Landroid/content/Context;Z)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_1

    :cond_5
    move v0, v3

    :goto_1
    return v0

    .line 1968
    .end local v1    # "ni":Landroid/net/NetworkInfo;
    .end local v2    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    :cond_6
    :goto_2
    return v0
.end method

.method public isNetworkRequested(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1991
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isPendedEPDGWeakSignal(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 258
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPendedEPDGWeakSignal()Z

    move-result v0

    return v0
.end method

.method public isPsOnlyReg(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 337
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPsOnlyReg()Z

    move-result v0

    return v0
.end method

.method protected isSuspended(Landroid/net/NetworkInfo;)Z
    .locals 5
    .param p1, "networkInfo"    # Landroid/net/NetworkInfo;

    .line 1810
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1811
    return v0

    .line 1814
    :cond_0
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    .line 1815
    .local v1, "networkType":I
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v2

    sget-object v3, Landroid/net/NetworkInfo$State;->SUSPENDED:Landroid/net/NetworkInfo$State;

    if-ne v2, v3, :cond_1

    const/4 v0, 0x1

    .line 1817
    .local v0, "suspended":Z
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSuspended ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "] networktype ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1819
    return v0
.end method

.method public isVoiceRoaming(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 309
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isVoiceRoaming()Z

    move-result v0

    return v0
.end method

.method public isWfcPreferred(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 2123
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mContext:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(Landroid/content/Context;II)I

    move-result v0

    .line 2125
    .local v0, "wfcPreferred":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isWfcPref"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2126
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2127
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    :cond_0
    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    return v3
.end method

.method public isWifiConnected()Z
    .locals 7

    .line 1873
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 1874
    .local v4, "network":Landroid/net/Network;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v5, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    .line 1875
    .local v5, "nc":Landroid/net/NetworkCapabilities;
    if-eqz v5, :cond_1

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_1

    const/16 v6, 0xc

    .line 1876
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-nez v6, :cond_0

    const/4 v6, 0x4

    .line 1877
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1878
    :cond_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v6, v4}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 1879
    .local v6, "ni":Landroid/net/NetworkInfo;
    if-eqz v6, :cond_1

    .line 1880
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1881
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    return v0

    .line 1873
    .end local v4    # "network":Landroid/net/Network;
    .end local v5    # "nc":Landroid/net/NetworkCapabilities;
    .end local v6    # "ni":Landroid/net/NetworkInfo;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1886
    :cond_2
    return v2
.end method

.method protected readPcscfFromLinkProperties(Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;)Ljava/util/List;
    .locals 8
    .param p1, "lp"    # Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 824
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "readPcscfFromLinkProperties:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 826
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 827
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "readPcscfFromLinkProperties: LP is not exist."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    return-object v0

    .line 830
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getPcscfServers()Ljava/util/List;

    move-result-object v1

    .line 831
    .local v1, "pcscfServers":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 832
    const-string v2, ""

    .line 833
    .local v2, "addr":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    .line 834
    .local v4, "ia":Ljava/net/InetAddress;
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    .line 835
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "0.0.0.0"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 836
    const-string v5, "0:0:0:0:0:0:0:0"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "::"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 837
    goto :goto_0

    .line 839
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "pcscfList: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 841
    .end local v4    # "ia":Ljava/net/InetAddress;
    goto :goto_0

    .line 843
    .end local v2    # "addr":Ljava/lang/String;
    :cond_3
    return-object v0
.end method

.method public registerForNetworkState(Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1248
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1249
    return-void
.end method

.method public registerPhoneStateListener(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1257
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1258
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 1259
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v1, "do not register to non-DDS PhoneStateListener"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1260
    return-void

    .line 1263
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerPhoneStateListener:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1265
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 1266
    .local v0, "subId":I
    if-gez v0, :cond_1

    .line 1267
    return-void

    .line 1270
    :cond_1
    new-instance v1, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;

    invoke-direct {v1, p0, p1, v0}, Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;-><init>(Lcom/sec/internal/ims/imsservice/PdnController;II)V

    .line 1271
    .local v1, "psli":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getPhoneStateListener(I)Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;

    move-result-object v2

    if-nez v2, :cond_2

    .line 1272
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateListener:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1274
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-virtual {v2, v1, v0, p1}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->registerListener(Landroid/telephony/PhoneStateListener;II)V

    .line 1275
    return-void
.end method

.method public removeRouteToHostAddress(ILjava/lang/String;)Z
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "hostAddress"    # Ljava/lang/String;

    .line 1721
    const/4 v0, 0x0

    .line 1723
    .local v0, "result":Z
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeRouteToHostAddress: hostAddress "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " networkType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1728
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1732
    .local v2, "address":Ljava/net/InetAddress;
    nop

    .line 1734
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 1744
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-static {v1, p1, v2}, Lcom/sec/ims/extensions/ConnectivityManagerExt;->removeRouteToHostAddress(Landroid/net/ConnectivityManager;ILjava/net/InetAddress;)Z

    move-result v0

    .line 1747
    return v0

    .line 1735
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "removeAddressFromRouteTable: empty address."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    return v1

    .line 1729
    .end local v2    # "address":Ljava/net/InetAddress;
    :catch_0
    move-exception v2

    .line 1730
    .local v2, "e":Ljava/net/UnknownHostException;
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "removeRouteToHostAddress: invalid address -  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1731
    return v1
.end method

.method public requestRouteToHostAddress(ILjava/lang/String;)Z
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "hostAddress"    # Ljava/lang/String;

    .line 1696
    const/4 v0, 0x0

    .line 1698
    .local v0, "result":Z
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestRouteToHostAddress: hostAddress "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " networkType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1707
    .local v2, "address":Ljava/net/InetAddress;
    nop

    .line 1709
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 1713
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestRouteToHostAddress address : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1714
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-static {v1, p1, v2}, Lcom/sec/ims/extensions/ConnectivityManagerExt;->requestRouteToHostAddress(Landroid/net/ConnectivityManager;ILjava/net/InetAddress;)Z

    move-result v0

    .line 1716
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestRouteToHostAddress result : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1717
    return v0

    .line 1710
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v4, "addAddressToRoute: empty address."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1711
    return v1

    .line 1704
    .end local v2    # "address":Ljava/net/InetAddress;
    :catch_0
    move-exception v2

    .line 1705
    .local v2, "e":Ljava/net/UnknownHostException;
    sget-object v3, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestRouteToHostAddress: invalid address -  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1706
    return v1
.end method

.method public resetNetworkState(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 602
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    .line 603
    .local v0, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    if-eqz v0, :cond_0

    .line 604
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataNetworkType(I)V

    .line 605
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setMobileDataNetworkType(I)V

    .line 606
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setDataRegState(I)V

    .line 607
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setVoiceRegState(I)V

    .line 608
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setMobileDataRegState(I)V

    .line 609
    sget v2, Lcom/sec/ims/extensions/ServiceStateExt;->SNAPSHOT_STATUS_DEACTIVATED:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setSnapshotState(I)V

    .line 610
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setLastRequestedNetworkType(I)V

    .line 611
    invoke-static {}, Landroid/telephony/CellLocation;->getEmpty()Landroid/telephony/CellLocation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setCellLocation(Landroid/telephony/CellLocation;)V

    .line 613
    :cond_0
    return-void
.end method

.method public setPendedEPDGWeakSignal(IZ)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "status"    # Z

    .line 262
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setPendedEPDGWeakSignal"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 263
    if-eqz p2, :cond_4

    .line 264
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 265
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    .line 266
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    if-nez v1, :cond_1

    .line 267
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "setPendedEPDGWeakSignal, networkState is not exist."

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 269
    return-void

    .line 271
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 272
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    .line 273
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 274
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_2

    .line 275
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 276
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v1

    const/16 v3, 0xd

    if-eq v1, v3, :cond_3

    .line 277
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataNetworkType()I

    move-result v1

    const/16 v3, 0xe

    if-eq v1, v3, :cond_3

    .line 279
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    .line 280
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getDataRegState()I

    move-result v1

    if-nez v1, :cond_3

    .line 281
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string v3, "VzW/ATT/TMOUS : LOST_LTE_WIFI_CONNECTION:12"

    invoke-static {v1, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 283
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setPendedEpdgWeakSignal(Z)V

    .line 286
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_3
    goto :goto_0

    .line 287
    :cond_4
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setPendedEpdgWeakSignal(Z)V

    .line 289
    :goto_0
    return-void
.end method

.method public startPdnConnectivity(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I
    .locals 1
    .param p1, "networkType"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1304
    const/4 v0, -0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->startPdnConnectivity(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;I)I

    move-result v0

    return v0
.end method

.method public startPdnConnectivity(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;I)I
    .locals 3
    .param p1, "networkType"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
    .param p3, "phoneId"    # I

    .line 1309
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startPdnConnectivity: networkType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1311
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0, p1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1313
    .local v0, "ni":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1314
    sget-object v1, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "startPdnConnectivity: not available"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    const/4 v1, 0x2

    return v1

    .line 1318
    :cond_0
    const/16 v1, 0x65

    invoke-virtual {p0, v1, p1, p3, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessage(Landroid/os/Message;)Z

    .line 1320
    const/4 v1, 0x1

    return v1
.end method

.method public stopPdnConnectivity(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I
    .locals 5
    .param p1, "network"    # I
    .param p2, "phoneId"    # I
    .param p3, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1650
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    monitor-enter v0

    .line 1651
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkCallbacks:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;

    .line 1652
    .local v1, "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "stopPdnConnectivity: network "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", callback is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1653
    if-eqz v1, :cond_0

    const-string v4, "exist"

    goto :goto_0

    :cond_0
    const-string v4, "null"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1652
    invoke-virtual {v2, p2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1654
    if-eqz v1, :cond_1

    .line 1655
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;->setDisconnectRequested()V

    goto :goto_1

    .line 1657
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "requestStopNetwork: callback not found"

    invoke-static {v2, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1658
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1659
    const/4 v2, 0x2

    monitor-exit v0

    return v2

    .line 1662
    .end local v1    # "callback":Lcom/sec/internal/ims/imsservice/PdnController$NetworkCallback;
    :cond_2
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1664
    const/16 v0, 0x6b

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessage(Landroid/os/Message;)Z

    .line 1665
    const/4 v0, 0x1

    return v0

    .line 1662
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I
    .locals 1
    .param p1, "network"    # I
    .param p2, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 1646
    iget v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mDefaultPhoneId:I

    invoke-virtual {p0, p1, v0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->stopPdnConnectivity(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 2094
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2095
    .local v0, "builder":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    .line 2096
    .local v2, "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " phoneId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getSimSlot()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2097
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mIsEpdgConnected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEpdgConnected()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2098
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " isWifiConnected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2099
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mVopsIndication: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getVopsIndication()Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mDataRoaming:  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataRoaming()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2101
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mDataConnectionState: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isDataConnectedState()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2102
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mVoiceRoaming: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isVoiceRoaming()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mEmergencyOnly: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isEmergencyOnly()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2104
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mIsDisconnecting: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mIsDisconnecting:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2105
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mPendedEPDGWeakSignal: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->isPendedEPDGWeakSignal()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2106
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " mEmcbsIndication: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->getEmcBsIndication()Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2107
    .end local v2    # "ns":Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;
    goto/16 :goto_0

    .line 2108
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public translateNetworkBearer(I)I
    .locals 3
    .param p1, "bearer"    # I

    .line 2149
    if-nez p1, :cond_0

    .line 2150
    const/4 v0, 0x0

    return v0

    .line 2151
    :cond_0
    const/4 v0, 0x1

    if-ne v0, p1, :cond_1

    .line 2152
    return v0

    .line 2154
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid bearer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2155
    const/4 v0, -0x1

    return v0
.end method

.method public unRegisterPhoneStateListener(I)V
    .locals 2
    .param p1, "simSlot"    # I

    .line 1288
    sget-object v0, Lcom/sec/internal/ims/imsservice/PdnController;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unRegisterPhoneStateListener:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1290
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->unRegisterListener(I)V

    .line 1291
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getPhoneStateListener(I)Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;

    move-result-object v0

    .line 1292
    .local v0, "removeObj":Lcom/sec/internal/ims/imsservice/PdnController$PhoneStateListenerInternal;
    if-eqz v0, :cond_0

    .line 1293
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mPhoneStateListener:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1295
    :cond_0
    return-void
.end method

.method public unregisterForNetworkState(Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 1253
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController;->mNetworkStateListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1254
    return-void
.end method
