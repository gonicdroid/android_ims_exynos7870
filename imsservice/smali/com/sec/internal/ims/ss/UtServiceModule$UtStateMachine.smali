.class public Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UtStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;,
        Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;
    }
.end annotation


# static fields
.field public static final DOCUMENT_CACHE_RESET_TIMEOUT:I = 0x3e8

.field public static final EVENT_CACHE_RESULT_PARSE:I = 0xd

.field private static final EVENT_DISCONNECT_PDN:I = 0x2

.field private static final EVENT_DOCUMENT_CACHE_RESET:I = 0x5

.field public static final EVENT_GET_RESULT_FAIL:I = 0xb

.field public static final EVENT_GET_RESULT_SUCCESS:I = 0xa

.field public static final EVENT_INIT_SS_403:I = 0xe

.field private static final EVENT_PDN_CONNECTED:I = 0x1

.field private static final EVENT_PDN_DISCONNECTED:I = 0x3

.field public static final EVENT_REQUEST_FAIL:I = 0xc

.field public static final EVENT_REQUEST_TIMEOUT:I = 0xf

.field private static final EVENT_SEPARATE_CF_ALL:I = 0x8

.field private static final EVENT_SEPARATE_MEDIA:I = 0x9

.field private static final EVENT_SEPERATE_CFNL:I = 0x6

.field private static final EVENT_SEPERATE_CFNRY:I = 0x7

.field private static final EVENT_TERMINAL_REQUEST:I = 0x4

.field public static final HTTP_CONNECTION_TIMEOUT:J = 0x2710L

.field public static final HTTP_READ_TIMEOUT:J = 0x2710L

.field public static final HTTP_READ_TIMEOUT_GCF:J = 0x7d0L

.field public static final MAX_RETRY_COUNT_412:I = 0x3

.field public static final PDN_LINGER_TIMEOUT:I = 0x1388

.field public static final QUERY_FIRST:I = 0x65

.field public static final REQUEST_PDN:I = 0x64

.field public static final SS_1HOUR_FOR_403TIME:I = 0x36ee80


# instance fields
.field private isGetAfter412:Z

.field private isGetBeforePut:Z

.field private mAirplaneModeObserver:Landroid/database/ContentObserver;

.field private mApn:Lcom/sec/internal/ims/ss/ApnSettings;

.field private mBsfRetryCounter:I

.field protected mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

.field private mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

.field private final mConnection:Landroid/content/ServiceConnection;

.field private mCount412RetryDone:I

.field protected mDnsAddresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field private mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

.field private mForce403Error:Z

.field private mGetSrvDocAfterFlightModeOff:Z

.field protected mHasCFCache:Z

.field protected mHasICBCache:Z

.field protected mHasOCBCache:Z

.field protected mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

.field private mIsFailedBySuspended:Z

.field private mIsGetSdBy404:Z

.field private mIsRunningRequest:Z

.field private mIsSuspended:Z

.field private mIsUtConnectionError:Z

.field protected mListener:Lcom/sec/ims/ss/IImsUtEventListener;

.field protected mLocalAddress:Ljava/net/InetAddress;

.field private mMainCondition:I

.field private mNafRetryCounter:I

.field private mNetwork:Landroid/net/Network;

.field protected mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

.field mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

.field private mPdnRetryCounter:I

.field private mPdnType:I

.field private mPendingRequests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/UtProfile;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneId:I

.field private mPrevGetType:I

.field protected mPreviousCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

.field protected mProfile:Lcom/sec/internal/ims/ss/UtProfile;

.field private final mRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

.field protected mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

.field protected mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

.field private mSeparatedCfAll:Z

.field private mSeparatedMedia:Z

.field private mSeperatedCFNL:Z

.field private mSeperatedCFNRY:Z

.field private mSocketFactory:Ljavax/net/SocketFactory;

.field private mSoftPhoneAccountId:Ljava/lang/String;

.field private mSoftPhoneClientId:I

.field private mSoftphoneBound:Z

.field private final mSoftphoneHandler:Landroid/os/Handler;

.field private mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

.field private final mSupplementaryServiceListener:Lcom/sec/vsim/attsoftphone/ISupplementaryServiceListener;

.field protected mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

.field mUtCallback:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

.field private mUtRetryCounter:I

.field private needPdnRequestForCW:Z

.field private pdnIntentMessage:Landroid/os/Message;

.field final synthetic this$0:Lcom/sec/internal/ims/ss/UtServiceModule;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 4
    .param p1, "this$0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 1222
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1223
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 1089
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSocketFactory:Ljavax/net/SocketFactory;

    .line 1090
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    .line 1091
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    .line 1092
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mApn:Lcom/sec/internal/ims/ss/ApnSettings;

    .line 1095
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    .line 1096
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    .line 1097
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    .line 1098
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNL:Z

    .line 1099
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    .line 1100
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedMedia:Z

    .line 1101
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mMainCondition:I

    .line 1102
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mForce403Error:Z

    .line 1103
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetBeforePut:Z

    .line 1104
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetAfter412:Z

    .line 1105
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedCfAll:Z

    .line 1106
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPrevGetType:I

    .line 1107
    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    .line 1108
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsSuspended:Z

    .line 1109
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsFailedBySuspended:Z

    .line 1110
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsGetSdBy404:Z

    .line 1112
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    .line 1114
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    .line 1115
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    .line 1117
    new-instance v3, Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-direct {v3}, Lcom/sec/internal/ims/ss/CallForwardingData;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPreviousCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 1118
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 1119
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 1120
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 1122
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 1123
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    .line 1124
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 1156
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    .line 1158
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    .line 1159
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    .line 1160
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mGetSrvDocAfterFlightModeOff:Z

    .line 1161
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mLocalAddress:Ljava/net/InetAddress;

    .line 1162
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mDnsAddresses:Ljava/util/List;

    .line 1163
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->pdnIntentMessage:Landroid/os/Message;

    .line 1165
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    .line 1166
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    .line 1167
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    .line 1168
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    .line 1169
    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    .line 1170
    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    .line 1171
    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnRetryCounter:I

    .line 1172
    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtRetryCounter:I

    .line 1173
    iput-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    .line 1174
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    .line 1205
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConnection:Landroid/content/ServiceConnection;

    .line 4006
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    .line 4077
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$5;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$5;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtCallback:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    .line 4131
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    .line 4204
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$7;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSupplementaryServiceListener:Lcom/sec/vsim/attsoftphone/ISupplementaryServiceListener;

    .line 4236
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$8;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$8;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneHandler:Landroid/os/Handler;

    .line 1224
    iput-object p0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1226
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    .line 1227
    new-instance v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    .line 1229
    return-void
.end method

.method private UpdateDnsInfo()V
    .locals 10

    .line 4090
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->getDnsServers(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Ljava/util/List;

    move-result-object v0

    .line 4091
    .local v0, "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "UtServiceModule"

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 4093
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mDnsAddresses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 4094
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 4095
    .local v3, "itdns":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mDnsAddresses:Ljava/util/List;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    invoke-virtual {v5, v3}, Landroid/net/Network;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4096
    nop

    .end local v3    # "itdns":Ljava/lang/String;
    goto :goto_0

    .line 4097
    :catch_0
    move-exception v2

    .line 4098
    .local v2, "e":Ljava/net/UnknownHostException;
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v4, "UnknownHostException"

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4099
    .end local v2    # "e":Ljava/net/UnknownHostException;
    :cond_0
    nop

    .line 4106
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    .line 4108
    .local v2, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz v2, :cond_2

    .line 4109
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getLinkAddresses()Ljava/util/List;

    move-result-object v3

    .line 4110
    .local v3, "linkAddrList":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    if-eqz v3, :cond_2

    .line 4111
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/LinkAddress;

    .line 4112
    .local v5, "la":Landroid/net/LinkAddress;
    invoke-virtual {v5}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    .line 4113
    .local v6, "addresss":Ljava/net/InetAddress;
    if-eqz v6, :cond_1

    .line 4114
    iget v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "local ip: addresss"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4116
    :try_start_1
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/Network;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    iput-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mLocalAddress:Ljava/net/InetAddress;
    :try_end_1
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_1

    .line 4118
    goto :goto_2

    .line 4117
    :catch_1
    move-exception v7

    .line 4119
    :goto_2
    iget v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "local ip: address"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mLocalAddress:Ljava/net/InetAddress;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4121
    .end local v5    # "la":Landroid/net/LinkAddress;
    .end local v6    # "addresss":Ljava/net/InetAddress;
    :cond_1
    goto :goto_1

    .line 4124
    .end local v3    # "linkAddrList":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    :cond_2
    return-void

    .line 4101
    .end local v2    # "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    :cond_3
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v3, "Dns Service List is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4102
    const/16 v1, 0xc

    const/16 v2, 0x198

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 4103
    return-void
.end method

.method static synthetic access$1702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    iput p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnRetryCounter:I

    return p1
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    return v0
.end method

.method static synthetic access$2002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    iput p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    return p1
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPrevGetType:I

    return v0
.end method

.method static synthetic access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    iput p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPrevGetType:I

    return p1
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)Lcom/sec/internal/ims/ss/MEDIA;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedMedia:Z

    return v0
.end method

.method static synthetic access$2402(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedMedia:Z

    return p1
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mMainCondition:I

    return v0
.end method

.method static synthetic access$2502(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    iput p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mMainCondition:I

    return p1
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    return v0
.end method

.method static synthetic access$2602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNL:Z

    return v0
.end method

.method static synthetic access$2702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNL:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedCfAll:Z

    return v0
.end method

.method static synthetic access$2802(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedCfAll:Z

    return p1
.end method

.method static synthetic access$2902(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Ljavax/net/SocketFactory;)Ljavax/net/SocketFactory;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Ljavax/net/SocketFactory;

    .line 1086
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSocketFactory:Ljavax/net/SocketFactory;

    return-object p1
.end method

.method static synthetic access$3002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetBeforePut:Z

    return v0
.end method

.method static synthetic access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetBeforePut:Z

    return p1
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetAfter412:Z

    return v0
.end method

.method static synthetic access$3302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetAfter412:Z

    return p1
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isPutRequest()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->cacheExists()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isServiceActive()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConditionOnCfCache()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConditionOnCbCache()Z

    move-result v0

    return v0
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsGetSdBy404:Z

    return v0
.end method

.method static synthetic access$4602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsGetSdBy404:Z

    return p1
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    return v0
.end method

.method static synthetic access$4808(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    return v0
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    return v0
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    return p1
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsSuspended:Z

    return v0
.end method

.method static synthetic access$5202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsSuspended:Z

    return p1
.end method

.method static synthetic access$5300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsFailedBySuspended:Z

    return v0
.end method

.method static synthetic access$5302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsFailedBySuspended:Z

    return p1
.end method

.method static synthetic access$5400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$5800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$5900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->clearCachedSsData()V

    return-void
.end method

.method static synthetic access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 1086
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCFBundle(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$6200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$6300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 1086
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCBBundle(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$6400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # I

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$6500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$6900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 1086
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$7000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$7002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Landroid/net/Network;

    .line 1086
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/vsim/attsoftphone/ISoftphoneService;)Lcom/sec/vsim/attsoftphone/ISoftphoneService;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    .line 1086
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    return-object p1
.end method

.method static synthetic access$7102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/ApnSettings;)Lcom/sec/internal/ims/ss/ApnSettings;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/ss/ApnSettings;

    .line 1086
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mApn:Lcom/sec/internal/ims/ss/ApnSettings;

    return-object p1
.end method

.method static synthetic access$7200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->UpdateDnsInfo()V

    return-void
.end method

.method static synthetic access$7300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1086
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    return v0
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p1, "x1"    # Z

    .line 1086
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    return p1
.end method

.method private cacheExists()Z
    .locals 4

    .line 1563
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x65

    if-ne v0, v3, :cond_1

    .line 1564
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v0, :cond_0

    move v1, v2

    :cond_0
    return v1

    .line 1565
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v3, 0x67

    if-ne v0, v3, :cond_3

    .line 1566
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    return v1

    .line 1567
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v3, 0x69

    if-ne v0, v3, :cond_5

    .line 1568
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    return v1

    .line 1570
    :cond_5
    return v2
.end method

.method private clearCachedSsData()V
    .locals 1

    .line 1963
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 1964
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 1965
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 1966
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 1967
    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    .line 1968
    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 1969
    return-void
.end method

.method private convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;
    .locals 1
    .param p1, "ssClass"    # I

    .line 3503
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    .line 3509
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    return-object v0

    .line 3507
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    return-object v0

    .line 3505
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    return-object v0
.end method

.method private converteCbTypeToBitMask(I)I
    .locals 4
    .param p1, "cbType"    # I

    .line 1895
    const/4 v0, 0x0

    .line 1896
    .local v0, "result":I
    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-eq p1, v1, :cond_0

    .line 1914
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "UtServiceModule"

    const-string v3, "getCallBarring unexpected cbType"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1911
    :cond_0
    const/16 v0, 0xa

    .line 1912
    goto :goto_0

    .line 1905
    :cond_1
    const/4 v0, 0x4

    .line 1906
    goto :goto_0

    .line 1902
    :cond_2
    const/4 v0, 0x2

    .line 1903
    goto :goto_0

    .line 1899
    :cond_3
    const/4 v0, 0x1

    .line 1900
    goto :goto_0

    .line 1908
    :cond_4
    const/16 v0, 0x8

    .line 1909
    nop

    .line 1916
    :goto_0
    return v0
.end method

.method private generate3GPPDomain()Ljava/lang/String;
    .locals 11

    .line 2011
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 2012
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2013
    return-object v1

    .line 2016
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    .line 2017
    .local v2, "operator":Ljava/lang/String;
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    if-ge v3, v4, :cond_1

    goto :goto_0

    .line 2022
    :cond_1
    const/4 v3, 0x3

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 2023
    .local v5, "mcc":Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 2024
    .local v3, "mnc":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 2025
    .local v6, "sipUriBuilder":Ljava/lang/StringBuilder;
    const-string v7, "ims.mnc"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2026
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "%03d"

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v4

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2027
    const-string v4, ".mcc"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2028
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2029
    const-string v4, ".3gppnetwork.org"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2030
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 2031
    .end local v3    # "mnc":Ljava/lang/String;
    .end local v5    # "mcc":Ljava/lang/String;
    .end local v6    # "sipUriBuilder":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v3

    .line 2032
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 2033
    return-object v1

    .line 2018
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_2
    :goto_0
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v4, "UtServiceModule"

    const-string v5, "Invaild operator."

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2019
    return-object v1
.end method

.method private getMatchedMediaForCB(Lcom/sec/internal/ims/ss/CallBarringData;Lcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/MEDIA;
    .locals 4
    .param p1, "cache"    # Lcom/sec/internal/ims/ss/CallBarringData;
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 3514
    const/4 v0, 0x0

    .line 3516
    .local v0, "m":Lcom/sec/internal/ims/ss/MEDIA;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {p1, v1, p2}, Lcom/sec/internal/ims/ss/CallBarringData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3517
    move-object v0, p2

    goto :goto_0

    .line 3518
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->supportAlternativeMediaForCb:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {p1, v1, v2}, Lcom/sec/internal/ims/ss/CallBarringData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3519
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "UtServiceModule"

    const-string v3, "no exact CB rule media match -> media ALL should be used"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3521
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    .line 3524
    :cond_1
    :goto_0
    return-object v0
.end method

.method private getPdnType()I
    .locals 4

    .line 2114
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 2115
    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "apn_selection"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2117
    .local v0, "pdnType":Ljava/lang/String;
    const-string v1, "cbs"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2118
    sget v1, Lcom/sec/ims/extensions/ConnectivityManagerExt;->TYPE_MOBILE_CBS:I

    return v1

    .line 2119
    :cond_0
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2120
    const/4 v1, 0x0

    return v1

    .line 2121
    :cond_1
    const-string/jumbo v1, "wifi"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2122
    const/4 v1, 0x1

    return v1

    .line 2124
    :cond_2
    sget v1, Lcom/sec/ims/extensions/ConnectivityManagerExt;->TYPE_MOBILE_XCAP:I

    return v1
.end method

.method private hasConditionOnCbCache()Z
    .locals 5

    .line 1611
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/4 v1, 0x0

    const-string v2, "UtServiceModule"

    const/16 v3, 0x69

    if-ne v0, v3, :cond_0

    .line 1612
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/CallBarringData;->isExist(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1613
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The network doesn\'t have OCB condition "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1614
    return v1

    .line 1617
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/CallBarringData;->isExist(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1618
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The network doesn\'t have ICB condition "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1619
    return v1

    .line 1622
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private hasConditionOnCfCache()Z
    .locals 8

    .line 1586
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v1, 0x1

    const/4 v2, 0x7

    if-ne v0, v2, :cond_0

    .line 1587
    return v1

    .line 1590
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x0

    const-string v3, "The network doesn\'t have CF condition "

    const-string v4, "UtServiceModule"

    const/4 v5, 0x5

    const/4 v6, 0x4

    if-eq v0, v6, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v0, v5, :cond_1

    goto :goto_0

    .line 1602
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(I)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1603
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1604
    return v2

    .line 1591
    :cond_2
    :goto_0
    const/4 v0, 0x0

    .line 1592
    .local v0, "startCond":I
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v7, v5, :cond_3

    .line 1593
    const/4 v0, 0x1

    .line 1595
    :cond_3
    move v5, v0

    .local v5, "cond":I
    :goto_1
    if-ge v5, v6, :cond_5

    .line 1596
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v7, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(I)Z

    move-result v7

    if-nez v7, :cond_4

    .line 1597
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1598
    return v2

    .line 1595
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1601
    .end local v0    # "startCond":I
    .end local v5    # "cond":I
    :cond_5
    nop

    .line 1607
    :cond_6
    return v1
.end method

.method private isInvalidUtRequest()Z
    .locals 3

    .line 1707
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x65

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1709
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1710
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "Invalid request - Registration should have number."

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1711
    const/4 v0, 0x1

    return v0

    .line 1733
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private isPutRequest()Z
    .locals 1

    .line 2006
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isRequestAvailable(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 1670
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1671
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    const-string v2, "UtServiceModule"

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 1676
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DSDS_SI_DDS"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1677
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-eq p1, v3, :cond_1

    .line 1678
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_1

    .line 1679
    const-string v3, "do not trigger XCAP for non dds sim"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1680
    return v1

    .line 1683
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1684
    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileListWithMnoName(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v3

    .line 1685
    .local v3, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3

    .line 1686
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    if-eqz v4, :cond_2

    .line 1687
    return v5

    .line 1689
    :cond_2
    const-string v4, "isRequestAvailable(): no matched profile with SIM"

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1690
    return v1

    .line 1693
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$200(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z

    move-result-object v4

    aget-boolean v4, v4, p1

    if-nez v4, :cond_4

    .line 1694
    const-string v4, "isRequestAvailable(): UtStateMachine is not configured"

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1695
    return v1

    .line 1698
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isTerminalRequest()Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v4, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1300(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v4

    if-nez v4, :cond_5

    .line 1699
    const-string v4, "isRequestAvailable(): no xcap apn exist"

    invoke-static {v2, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1700
    return v1

    .line 1703
    :cond_5
    return v5

    .line 1672
    .end local v3    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_6
    :goto_0
    const-string v3, "isRequestAvailable(): Request not available because SIM is not ready"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1673
    return v1
.end method

.method private isServiceActive()Z
    .locals 2

    .line 1574
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x65

    if-ne v0, v1, :cond_0

    .line 1575
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->active:Z

    return v0

    .line 1576
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x67

    if-ne v0, v1, :cond_1

    .line 1577
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/CallBarringData;->active:Z

    return v0

    .line 1578
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x69

    if-ne v0, v1, :cond_2

    .line 1579
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/CallBarringData;->active:Z

    return v0

    .line 1581
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private makeCBBundle(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;
    .locals 3
    .param p1, "cbRule"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 3489
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3491
    .local v0, "bundle":Landroid/os/Bundle;
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v1, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    const-string/jumbo v2, "status"

    if-eqz v1, :cond_0

    .line 3492
    const/4 v1, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    .line 3494
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3496
    :goto_0
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v1, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const-string v2, "condition"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3497
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertMediaTypeToSsClass(Ljava/util/List;)I

    move-result v1

    const-string/jumbo v2, "serviceClass"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3499
    return-object v0
.end method

.method private makeCBRule(III)Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .locals 4
    .param p1, "condition"    # I
    .param p2, "serviceClass"    # I
    .param p3, "action"    # I

    .line 3431
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sec/internal/ims/ss/CallBarringData;->makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v0

    .line 3432
    .local v0, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbRuleId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    .line 3434
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v2, 0x1

    if-eq p3, v2, :cond_1

    const/4 v3, 0x3

    if-ne p3, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3436
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput p3, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3438
    return-object v0
.end method

.method private makeCFBundle(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;
    .locals 7
    .param p1, "cfRule"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 3442
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3444
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 3445
    .local v1, "bundle":Landroid/os/Bundle;
    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    const-string/jumbo v3, "status"

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3446
    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    .line 3448
    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3451
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const-string v3, "condition"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3452
    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 3453
    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    const-string v3, "+"

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v5, "ToA"

    if-eqz v2, :cond_1

    .line 3454
    const/16 v2, 0x91

    invoke-virtual {v1, v5, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_1

    .line 3456
    :cond_1
    const/16 v2, 0x81

    invoke-virtual {v1, v5, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3458
    :goto_1
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "number = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v6, v6, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "UtServiceModule"

    invoke-static {v6, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 3459
    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->getNumberFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3460
    .local v2, "tmpTarget":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 3461
    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v5, "+65"

    if-nez v3, :cond_2

    .line 3462
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 3464
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 3466
    :cond_3
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VODAFONE_QATAR:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_4

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 3467
    const-string v3, "+974"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/ss/UtUtils;->makeInternationNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3469
    :cond_4
    :goto_2
    invoke-static {v2, v0}, Lcom/sec/internal/ims/ss/UtUtils;->removeUriPlusPrefix(Ljava/lang/String;Lcom/sec/internal/ims/util/Mno;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "number"

    invoke-virtual {v1, v5, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3472
    .end local v2    # "tmpTarget":Ljava/lang/String;
    :cond_5
    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertMediaTypeToSsClass(Ljava/util/List;)I

    move-result v2

    .line 3473
    .local v2, "ssClass":I
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/16 v5, 0xff

    const-string/jumbo v6, "serviceClass"

    if-ne v0, v3, :cond_6

    if-ne v2, v5, :cond_6

    .line 3474
    invoke-virtual {v1, v6, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_3

    .line 3475
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VODAFONE_SPAIN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_7

    if-ne v2, v5, :cond_7

    .line 3476
    const/16 v3, 0x31

    invoke-virtual {v1, v6, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_3

    .line 3479
    :cond_7
    invoke-virtual {v1, v6, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3482
    :goto_3
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v3, :cond_8

    iget v3, v3, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    if-eqz v3, :cond_8

    .line 3483
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget v3, v3, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    const-string v4, "NoReplyTimer"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3485
    :cond_8
    return-object v1
.end method

.method private makeCFRule(IIILjava/lang/String;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .locals 3
    .param p1, "condition"    # I
    .param p2, "serviceClass"    # I
    .param p3, "action"    # I
    .param p4, "target"    # Ljava/lang/String;

    .line 3409
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sec/internal/ims/ss/CallForwardingData;->makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v0

    .line 3410
    .local v0, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCfRuleId(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 3412
    const/4 v1, 0x1

    if-eq p3, v1, :cond_1

    const/4 v2, 0x3

    if-ne p3, v2, :cond_0

    goto :goto_0

    .line 3416
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3417
    const/4 v1, 0x4

    if-ne p3, v1, :cond_2

    .line 3418
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    const-string v2, ""

    iput-object v2, v1, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_1

    .line 3413
    :cond_1
    :goto_0
    iget-object v2, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v1, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3414
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iput-object p4, v1, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3421
    :cond_2
    :goto_1
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput p3, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3423
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 3424
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtUtils;->getNumberFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3427
    :cond_3
    return-object v0
.end method

.method private processSpUtReqeust()V
    .locals 10

    .line 1626
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string/jumbo v2, "processSpUtReqeust"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1627
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    if-nez v0, :cond_0

    .line 1628
    return-void

    .line 1631
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x72

    if-ne v0, v2, :cond_1

    .line 1632
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    invoke-interface {v0, v2}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->getCallWaitingInfo(I)V

    goto/16 :goto_1

    .line 1633
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x73

    if-ne v0, v2, :cond_2

    .line 1634
    new-instance v0, Lcom/sec/vsim/attsoftphone/data/CallWaitingInfo;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->enable:Z

    invoke-direct {v0, v2}, Lcom/sec/vsim/attsoftphone/data/CallWaitingInfo;-><init>(Z)V

    .line 1635
    .local v0, "info":Lcom/sec/vsim/attsoftphone/data/CallWaitingInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    invoke-interface {v2, v3, v0}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->setCallWaitingInfo(ILcom/sec/vsim/attsoftphone/data/CallWaitingInfo;)V

    .line 1636
    .end local v0    # "info":Lcom/sec/vsim/attsoftphone/data/CallWaitingInfo;
    goto/16 :goto_1

    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x64

    if-ne v0, v2, :cond_3

    .line 1637
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    invoke-interface {v0, v2}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->getCallForwardingInfo(I)V

    goto :goto_1

    .line 1638
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x65

    if-ne v0, v2, :cond_8

    .line 1639
    const/4 v0, 0x0

    .line 1640
    .local v0, "retained":Z
    const/4 v2, 0x1

    .line 1642
    .local v2, "enable":Z
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_4

    .line 1643
    const/4 v2, 0x1

    .line 1644
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1645
    const/4 v0, 0x1

    goto :goto_0

    .line 1647
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_5

    .line 1648
    const/4 v2, 0x0

    .line 1649
    const/4 v0, 0x1

    goto :goto_0

    .line 1650
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_6

    .line 1651
    const/4 v2, 0x1

    .line 1652
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1653
    const/4 v0, 0x1

    goto :goto_0

    .line 1655
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-nez v3, :cond_7

    .line 1656
    const/4 v2, 0x0

    .line 1657
    const/4 v0, 0x0

    .line 1659
    :cond_7
    :goto_0
    new-instance v9, Lcom/sec/vsim/attsoftphone/data/CallForwardingInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v3, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v8, v3, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    move-object v3, v9

    move v4, v2

    move v5, v0

    invoke-direct/range {v3 .. v8}, Lcom/sec/vsim/attsoftphone/data/CallForwardingInfo;-><init>(ZZIILjava/lang/String;)V

    move-object v3, v9

    .line 1661
    .local v3, "info":Lcom/sec/vsim/attsoftphone/data/CallForwardingInfo;
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    invoke-interface {v4, v5, v3}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->setCallForwardingInfo(ILcom/sec/vsim/attsoftphone/data/CallForwardingInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1665
    .end local v0    # "retained":Z
    .end local v2    # "enable":Z
    .end local v3    # "info":Lcom/sec/vsim/attsoftphone/data/CallForwardingInfo;
    :cond_8
    :goto_1
    goto :goto_2

    .line 1663
    :catch_0
    move-exception v0

    .line 1664
    .local v0, "ex":Landroid/os/RemoteException;
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v3, "RemoteException happen"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1667
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_2
    return-void
.end method

.method private registerAirplaneModeObserver()V
    .locals 4

    .line 4127
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 4129
    return-void
.end method

.method private sendDisconnectPdnWithDelay()V
    .locals 8

    .line 2135
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2137
    const/16 v1, 0x1388

    .line 2138
    .local v1, "delay":I
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const-string v3, "UtServiceModule"

    const/16 v4, 0x74

    if-ne v2, v4, :cond_0

    .line 2139
    const/4 v1, 0x0

    goto :goto_1

    .line 2141
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    if-eqz v2, :cond_3

    .line 2142
    iget v1, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->delay_disconnect_pdn:I

    .line 2143
    const/16 v2, 0x1388

    if-le v1, v2, :cond_3

    .line 2144
    const/4 v2, 0x0

    .line 2145
    .local v2, "loadedSim":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v4

    .line 2147
    .local v4, "simmanagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_2

    .line 2148
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2149
    .local v6, "sim":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2150
    add-int/lit8 v2, v2, 0x1

    .line 2152
    .end local v6    # "sim":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_1
    goto :goto_0

    .line 2155
    :cond_2
    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "loadedSim: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2156
    if-lt v2, v0, :cond_3

    .line 2157
    const/16 v1, 0x1388

    .line 2163
    .end local v2    # "loadedSim":I
    .end local v4    # "simmanagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    :cond_3
    :goto_1
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendDisconnectPdnWithDelay: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2164
    int-to-long v2, v1

    invoke-virtual {p0, v0, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 2165
    return-void
.end method

.method private setCbUserConfig(Lcom/sec/internal/ims/ss/MEDIA;ZI)V
    .locals 6
    .param p1, "mediaType"    # Lcom/sec/internal/ims/ss/MEDIA;
    .param p2, "activate"    # Z
    .param p3, "bit"    # I

    .line 1872
    const/4 v0, 0x0

    .line 1873
    .local v0, "setValue":I
    const/4 v1, 0x0

    .line 1874
    .local v1, "target":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    const/4 v3, 0x0

    if-ne p1, v2, :cond_0

    .line 1875
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v2

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v5, "ss_volte_cb_pref"

    invoke-static {v2, v4, v5, v3}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 1877
    const-string/jumbo v1, "ss_volte_cb_pref"

    goto :goto_0

    .line 1878
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne p1, v2, :cond_1

    .line 1879
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v2

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v5, "ss_video_cb_pref"

    invoke-static {v2, v4, v5, v3}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 1881
    const-string/jumbo v1, "ss_video_cb_pref"

    .line 1883
    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 1884
    .local v2, "result":I
    if-eqz p2, :cond_2

    .line 1885
    or-int v2, v0, p3

    goto :goto_1

    .line 1887
    :cond_2
    not-int v3, p3

    and-int v2, v0, v3

    .line 1889
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v3, v4, v1, v2}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;I)V

    .line 1891
    return-void
.end method


# virtual methods
.method public bindSoftPhoneService()V
    .locals 4

    .line 4142
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    if-nez v0, :cond_0

    .line 4143
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 4144
    .local v0, "serviceIntent":Landroid/content/Intent;
    const-string v1, "com.sec.imsservice"

    const-string v2, "com.sec.internal.ims.entitlement.softphone.SoftphoneService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 4146
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 4147
    .end local v0    # "serviceIntent":Landroid/content/Intent;
    goto :goto_0

    .line 4148
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "mSoftphoneService is not null"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4149
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->connected()V

    .line 4151
    :goto_0
    return-void
.end method

.method protected completeUtRequest()V
    .locals 1

    .line 1379
    const/4 v0, 0x0

    .line 1380
    .local v0, "dummy":[Landroid/os/Bundle;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 1381
    return-void
.end method

.method protected completeUtRequest(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "result"    # Landroid/os/Bundle;

    .line 1391
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/os/Bundle;

    .line 1392
    .local v0, "response":[Landroid/os/Bundle;
    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1393
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 1394
    return-void
.end method

.method protected completeUtRequest(Z)V
    .locals 3
    .param p1, "result"    # Z

    .line 1384
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/os/Bundle;

    .line 1385
    .local v0, "response":[Landroid/os/Bundle;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 1386
    aget-object v1, v0, v2

    const-string/jumbo v2, "status"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1387
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 1388
    return-void
.end method

.method protected completeUtRequest([Landroid/os/Bundle;)V
    .locals 8
    .param p1, "response"    # [Landroid/os/Bundle;

    .line 1397
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 1398
    .local v0, "requestType":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->requestId:I

    .line 1400
    .local v1, "requestId":I
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "#IMSUT: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " < completeUtRequest"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1401
    invoke-static {v0, p1}, Lcom/sec/internal/ims/ss/UtUtils;->toStringFromResponse(I[Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1400
    const-string v4, "UtServiceModule"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1402
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 1403
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1404
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    invoke-static {v3, v5}, Lcom/sec/internal/ims/util/httpclient/DnsController;->correctServerAddr(II)V

    .line 1407
    :cond_0
    const/16 v3, 0xf

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1408
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v3, v3, Lcom/sec/internal/ims/ss/UtFeatureData;->isDisconnectXcapPdn:Z

    if-eqz v3, :cond_1

    .line 1409
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendDisconnectPdnWithDelay()V

    .line 1411
    :cond_1
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    .line 1412
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1414
    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1465
    :pswitch_0
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1100(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const/4 v7, 0x1

    aput-boolean v7, v5, v6

    .line 1466
    goto :goto_0

    .line 1432
    :pswitch_1
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    aget-object v6, p1, v3

    const-string/jumbo v7, "status"

    invoke-virtual {v6, v7, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-interface {v5, v1, v6}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationCallWaitingQueried(IZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1435
    goto :goto_0

    .line 1433
    :catch_0
    move-exception v5

    .line 1434
    .local v5, "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1436
    .end local v5    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 1442
    :pswitch_2
    :try_start_1
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    aget-object v6, p1, v3

    invoke-interface {v5, v1, v6}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationQueried(ILandroid/os/Bundle;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1445
    goto :goto_0

    .line 1443
    :catch_1
    move-exception v5

    .line 1444
    .restart local v5    # "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1446
    .end local v5    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 1425
    :pswitch_3
    :try_start_2
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v6, v6, Lcom/sec/internal/ims/ss/UtServiceModule;->mNumberNDate:[Ljava/lang/String;

    invoke-interface {v5, v1, p1, v6}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationCallBarringQueried(I[Landroid/os/Bundle;[Ljava/lang/String;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1428
    goto :goto_0

    .line 1426
    :catch_2
    move-exception v5

    .line 1427
    .restart local v5    # "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1429
    .end local v5    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 1452
    :pswitch_4
    iput v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    .line 1459
    :pswitch_5
    :try_start_3
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v5, v1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationUpdated(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    .line 1462
    goto :goto_0

    .line 1460
    :catch_3
    move-exception v5

    .line 1461
    .restart local v5    # "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1463
    .end local v5    # "e":Landroid/os/RemoteException;
    goto :goto_0

    .line 1417
    :pswitch_6
    :try_start_4
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v5, v1, p1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationCallForwardQueried(I[Landroid/os/Bundle;)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_4

    .line 1420
    goto :goto_0

    .line 1418
    :catch_4
    move-exception v5

    .line 1419
    .restart local v5    # "e":Landroid/os/RemoteException;
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1421
    .end local v5    # "e":Landroid/os/RemoteException;
    nop

    .line 1470
    :goto_0
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1471
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v5, "Process next request..."

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1472
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->processUtRequest()V

    goto :goto_1

    .line 1474
    :cond_2
    iput-boolean v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    .line 1476
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_6
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_5
        :pswitch_2
        :pswitch_5
        :pswitch_2
        :pswitch_5
        :pswitch_2
        :pswitch_5
        :pswitch_1
        :pswitch_4
        :pswitch_0
    .end packed-switch
.end method

.method public connected()V
    .locals 4

    .line 4183
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "connected is started"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4184
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getActiveAccount(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    .line 4185
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 4186
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "no active account, supplementary service is not available, grey out."

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 4188
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mAccountId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4189
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->registerSupplementaryServiceListener(Ljava/lang/String;)V

    .line 4191
    :goto_0
    return-void
.end method

.method protected createRuleId(Lcom/sec/internal/ims/ss/CallBarringData;)Ljava/util/List;
    .locals 11
    .param p1, "cbData"    # Lcom/sec/internal/ims/ss/CallBarringData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/ss/CallBarringData;",
            ")",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    .line 2957
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2958
    .local v0, "sibData":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 2959
    .local v2, "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v3, v3, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const/16 v4, 0xa

    if-ne v3, v4, :cond_3

    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    const-string v4, "DBL"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2960
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 2961
    .local v3, "tempBundle":Landroid/os/Bundle;
    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 2962
    .local v5, "bOneId":Ljava/lang/Boolean;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 2963
    .local v6, "number":Ljava/lang/StringBuilder;
    iget-object v7, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 2964
    .local v8, "uri":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 2965
    const-string v10, "$"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2967
    :cond_0
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 2968
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2969
    .end local v8    # "uri":Ljava/lang/String;
    goto :goto_1

    .line 2970
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "number"

    invoke-virtual {v3, v8, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2971
    iget-object v7, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v7, v7, Lcom/sec/internal/ims/ss/Condition;->state:Z

    const-string/jumbo v8, "status"

    if-eqz v7, :cond_2

    .line 2972
    invoke-virtual {v3, v8, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_2

    .line 2974
    :cond_2
    invoke-virtual {v3, v8, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2976
    :goto_2
    iget-object v4, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v4, v4, Lcom/sec/internal/ims/ss/Condition;->condition:I

    const-string v7, "condition"

    invoke-virtual {v3, v7, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2977
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2979
    .end local v2    # "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .end local v3    # "tempBundle":Landroid/os/Bundle;
    .end local v5    # "bOneId":Ljava/lang/Boolean;
    .end local v6    # "number":Ljava/lang/StringBuilder;
    :cond_3
    goto/16 :goto_0

    .line 2980
    :cond_4
    return-object v0
.end method

.method public deRegisterForUtEvent(Lcom/sec/ims/ss/IImsUtEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4318
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4319
    return-void
.end method

.method protected dequeueProfile()Lcom/sec/internal/ims/ss/UtProfile;
    .locals 3

    .line 1255
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtProfile;

    .line 1256
    .local v0, "retProfile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1257
    return-object v0
.end method

.method protected disconnectPdn()V
    .locals 4

    .line 2226
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2227
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disconnectPdn: mPdnType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2228
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 2229
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->stopPdnConnectivity(IILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)I

    .line 2230
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2232
    :cond_0
    return-void
.end method

.method protected enqueueProfile(Lcom/sec/internal/ims/ss/UtProfile;)V
    .locals 1
    .param p1, "profile"    # Lcom/sec/internal/ims/ss/UtProfile;

    .line 1251
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1252
    return-void
.end method

.method protected failUtRequest(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "error"    # Landroid/os/Bundle;

    .line 1479
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 1480
    .local v0, "requestType":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->requestId:I

    .line 1481
    .local v1, "requestId":I
    iget-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetAfter412:Z

    .line 1483
    .local v2, "isGet412":Z
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "#IMSUT: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " < failUtRequest"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1484
    invoke-static {v0, p1}, Lcom/sec/internal/ims/ss/UtUtils;->toStringFromError(ILandroid/os/Bundle;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1483
    const-string v5, "UtServiceModule"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1486
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetBeforePut:Z

    .line 1487
    iput-boolean v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetAfter412:Z

    .line 1488
    const/16 v4, 0xf

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1489
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    if-eqz v4, :cond_0

    if-eqz v4, :cond_1

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->isDisconnectXcapPdn:Z

    if-eqz v4, :cond_1

    .line 1490
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendDisconnectPdnWithDelay()V

    .line 1492
    :cond_1
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    .line 1493
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1495
    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 1497
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    const-string v7, "errorCode"

    if-eq v4, v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_3

    :cond_2
    invoke-virtual {p1, v7, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/16 v8, 0x193

    if-ne v6, v8, :cond_3

    .line 1498
    iget v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v8, "CTC have to retry to CDMA dial"

    invoke-static {v5, v6, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1499
    const/16 v6, 0x1389

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1502
    :cond_3
    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 1550
    :pswitch_1
    goto :goto_1

    .line 1505
    :pswitch_2
    const/4 v6, 0x1

    if-ne v2, v6, :cond_4

    .line 1506
    :try_start_0
    iput v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    .line 1507
    const/16 v6, 0x19c

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1508
    const-string v6, "errorMsg"

    const-string v7, "Precondition Failed"

    invoke-virtual {p1, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1509
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v6, v1, p1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationUpdateFailed(ILandroid/os/Bundle;)V

    goto :goto_0

    .line 1511
    :cond_4
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v6, v1, p1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationQueryFailed(ILandroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1515
    :goto_0
    goto :goto_1

    .line 1513
    :catch_0
    move-exception v6

    .line 1514
    .local v6, "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1516
    .end local v6    # "e":Landroid/os/RemoteException;
    goto :goto_1

    .line 1537
    :pswitch_3
    iput v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCount412RetryDone:I

    .line 1544
    :pswitch_4
    :try_start_1
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v6, v1, p1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationUpdateFailed(ILandroid/os/Bundle;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1547
    goto :goto_1

    .line 1545
    :catch_1
    move-exception v6

    .line 1546
    .restart local v6    # "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1548
    .end local v6    # "e":Landroid/os/RemoteException;
    goto :goto_1

    .line 1526
    :pswitch_5
    :try_start_2
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    invoke-interface {v6, v1, p1}, Lcom/sec/ims/ss/IImsUtEventListener;->onUtConfigurationQueryFailed(ILandroid/os/Bundle;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1529
    goto :goto_1

    .line 1527
    :catch_2
    move-exception v6

    .line 1528
    .restart local v6    # "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1530
    .end local v6    # "e":Landroid/os/RemoteException;
    nop

    .line 1554
    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 1555
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v6, "Process next request..."

    invoke-static {v5, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1556
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->processUtRequest()V

    goto :goto_2

    .line 1558
    :cond_5
    iput-boolean v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    .line 1560
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_3
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_3
    .end packed-switch
.end method

.method public getActiveAccount(Landroid/content/Context;)Ljava/lang/String;
    .locals 9
    .param p1, "mContext"    # Landroid/content/Context;

    .line 4163
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "getActiveAccount is started"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4164
    const/4 v0, 0x0

    .line 4165
    .local v0, "mAccountId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/vsim/contracts/SoftphoneContract$SoftphoneAccount;->buildActiveAccountUri()Landroid/net/Uri;

    move-result-object v8

    .line 4166
    .local v8, "uri":Landroid/net/Uri;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 4167
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    .line 4168
    :try_start_0
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "found "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " active users"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4169
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-nez v1, :cond_0

    .line 4170
    const/4 v0, 0x0

    goto :goto_1

    .line 4172
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 4173
    const-string v1, "account_id"

    .line 4174
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 4173
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_1

    .line 4166
    :catchall_0
    move-exception v1

    .end local v0    # "mAccountId":Ljava/lang/String;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .end local p1    # "mContext":Landroid/content/Context;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 4178
    .restart local v0    # "mAccountId":Ljava/lang/String;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .restart local p1    # "mContext":Landroid/content/Context;
    :catchall_1
    move-exception v3

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v4

    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 4179
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v0
.end method

.method protected getCallBarringRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .locals 8
    .param p1, "type"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 3280
    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 3281
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .local v0, "CBCache":Lcom/sec/internal/ims/ss/CallBarringData;
    goto :goto_0

    .line 3283
    .end local v0    # "CBCache":Lcom/sec/internal/ims/ss/CallBarringData;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 3286
    .restart local v0    # "CBCache":Lcom/sec/internal/ims/ss/CallBarringData;
    :goto_0
    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_4

    .line 3287
    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getMatchedMediaForCB(Lcom/sec/internal/ims/ss/CallBarringData;Lcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    .line 3289
    .local v4, "m":Lcom/sec/internal/ims/ss/MEDIA;
    if-eqz v4, :cond_4

    .line 3290
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v5

    .line 3291
    .local v5, "temp":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v6, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v6, v6, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 3292
    iget-object v6, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-eq v7, v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v1, v3, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    iput-boolean v2, v6, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3294
    iget-object v1, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3296
    :cond_3
    return-object v5

    .line 3300
    .end local v4    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v5    # "temp":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_4
    new-instance v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    invoke-direct {v4}, Lcom/sec/internal/ims/ss/CallBarringData$Rule;-><init>()V

    .line 3301
    .local v4, "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iput-boolean v2, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    .line 3302
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbRuleId()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    .line 3303
    new-instance v5, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v5}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 3304
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iput v6, v5, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 3305
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-eq v6, v1, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v1, v3, :cond_6

    :cond_5
    move v2, v3

    :cond_6
    iput-boolean v2, v5, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3307
    iget-object v1, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3309
    if-nez v0, :cond_7

    .line 3310
    new-instance v1, Lcom/sec/internal/ims/ss/CallBarringData;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/CallBarringData;-><init>()V

    move-object v0, v1

    .line 3312
    :cond_7
    iget-object v1, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 3313
    iget-object v1, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3314
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    .line 3316
    return-object v4
.end method

.method protected getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .locals 7
    .param p1, "condition"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 3320
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3322
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eqz v1, :cond_13

    invoke-virtual {v1, p1, p2}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BEELINE_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    .line 3323
    invoke-virtual {v1, p1, v4}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_13

    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 3324
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(I)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 3325
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;-><init>()V

    .line 3326
    .local v1, "temp":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v4, :cond_4

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_5

    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v4, p1, p2}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 3327
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v1

    .line 3328
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v4, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 3329
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3330
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BEELINE_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_6

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 3331
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v1

    goto :goto_0

    .line 3332
    :cond_6
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v4, :cond_7

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_8

    :cond_7
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v4, p1, p2}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 3333
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v1

    .line 3334
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-interface {v4, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 3335
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3337
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v4, p1, p2}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v1

    .line 3340
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_c

    .line 3342
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-nez v2, :cond_9

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_9

    .line 3343
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v4, "UtServiceModule"

    const-string v6, "number change prevented for deactivation"

    invoke-static {v4, v2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 3345
    :cond_9
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    iput-object v4, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3348
    :goto_1
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-eq v4, v5, :cond_a

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v6, 0x3

    if-ne v4, v6, :cond_b

    :cond_a
    move v3, v5

    :cond_b
    iput-boolean v3, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    goto :goto_2

    .line 3350
    :cond_c
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v4, v5, :cond_d

    .line 3352
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v5, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3353
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_f

    .line 3354
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    iput-object v3, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_2

    .line 3356
    :cond_d
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v4, v2, :cond_e

    .line 3357
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    const-string v4, ""

    iput-object v4, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3358
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v3, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    goto :goto_2

    .line 3360
    :cond_e
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v3, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3362
    :cond_f
    :goto_2
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v3, v2, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3364
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_11

    .line 3365
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    const-string/jumbo v3, "sip:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    const-string/jumbo v3, "tel:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3366
    const-string/jumbo v3, "voicemail:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 3367
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_3

    .line 3368
    :cond_10
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOBILE_PL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_11

    .line 3369
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtUtils;->getNumberFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3373
    :cond_11
    :goto_3
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    if-eqz v2, :cond_12

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_12

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_12

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_12

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_12

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_12

    .line 3374
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 3377
    :cond_12
    return-object v1

    .line 3380
    .end local v1    # "temp":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_13
    new-instance v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;-><init>()V

    .line 3381
    .local v1, "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    new-instance v4, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v4}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    iput-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 3382
    new-instance v4, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v4}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 3384
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_14

    .line 3385
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v5, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtUtils;->getNumberFromURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    .line 3388
    :cond_14
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    iput-object v5, v4, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3389
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCfRuleId(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 3390
    iget-object v4, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput p1, v4, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 3391
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-eqz v4, :cond_15

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v4, v2, :cond_16

    .line 3393
    :cond_15
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v3, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3395
    :cond_16
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v3, v2, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3397
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-nez v2, :cond_17

    .line 3398
    new-instance v2, Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-direct {v2}, Lcom/sec/internal/ims/ss/CallForwardingData;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 3401
    :cond_17
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 3402
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3403
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/CallForwardingData;->setRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V

    .line 3405
    return-object v1
.end method

.method protected getCbRuleId()Ljava/lang/String;
    .locals 3

    .line 3528
    const-string v0, ""

    .line 3529
    .local v0, "ruleId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x67

    if-eq v1, v2, :cond_1

    const/16 v2, 0x69

    if-eq v1, v2, :cond_0

    .line 3542
    return-object v0

    .line 3531
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OCB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->createCBRequestId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 3534
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbicwr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 3535
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbicwr:Ljava/lang/String;

    return-object v1

    .line 3536
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbaic:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 3537
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbaic:Ljava/lang/String;

    return-object v1

    .line 3539
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ICB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->createCBRequestId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method protected getCbRuleSet(I)Lcom/sec/internal/ims/ss/CallBarringData;
    .locals 9
    .param p1, "type"    # I

    .line 3211
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3213
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v1, 0x0

    .line 3214
    .local v1, "CBCache":Lcom/sec/internal/ims/ss/CallBarringData;
    const/16 v2, 0x69

    if-ne p1, v2, :cond_0

    .line 3215
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    goto :goto_0

    .line 3217
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 3220
    :goto_0
    if-eqz v1, :cond_c

    .line 3222
    :try_start_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/ss/CallBarringData;->clone()Lcom/sec/internal/ims/ss/CallBarringData;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 3225
    goto :goto_1

    .line 3223
    :catch_0
    move-exception v2

    .line 3224
    .local v2, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v2}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 3227
    .end local v2    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_1
    const/4 v2, 0x0

    .line 3229
    .local v2, "matched":Z
    iget-object v3, v1, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 3230
    .local v4, "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ELISA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_CZ:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_2

    :cond_1
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v5, v5, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v5, v6, :cond_2

    .line 3231
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 3232
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3235
    :cond_2
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v5, v5, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v5, v6, :cond_6

    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v5, v5, Lcom/sec/internal/ims/ss/UtFeatureData;->supportAlternativeMediaForCb:Z

    if-eqz v5, :cond_6

    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v6, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    .line 3236
    invoke-interface {v5, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 3237
    :cond_3
    const/4 v2, 0x1

    .line 3239
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v7, 0x1

    if-eq v6, v7, :cond_5

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    const/4 v8, 0x3

    if-ne v6, v8, :cond_4

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :cond_5
    :goto_3
    iput-boolean v7, v5, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3241
    iget-object v5, v4, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v6, v5, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3243
    .end local v4    # "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_6
    goto/16 :goto_2

    .line 3246
    :cond_7
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_a

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/16 v4, 0xa

    if-ne v3, v4, :cond_a

    .line 3247
    new-instance v3, Lcom/sec/internal/ims/ss/CallBarringData;

    invoke-direct {v3}, Lcom/sec/internal/ims/ss/CallBarringData;-><init>()V

    .line 3248
    .local v3, "CBCacheKddi":Lcom/sec/internal/ims/ss/CallBarringData;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v3, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    .line 3249
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    const/4 v5, 0x6

    invoke-virtual {v1, v5, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 3250
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    goto :goto_4

    .line 3252
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    invoke-direct {p0, v4, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCBRule(III)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v4

    .line 3253
    .local v4, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    .line 3255
    .end local v4    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :goto_4
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->valueList:[Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->parseSIBtarget([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 3256
    .local v5, "tmprule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v6, v3, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3257
    .end local v5    # "tmprule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    goto :goto_5

    .line 3258
    :cond_9
    return-object v3

    .line 3260
    .end local v3    # "CBCacheKddi":Lcom/sec/internal/ims/ss/CallBarringData;
    :cond_a
    if-nez v2, :cond_b

    .line 3261
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    invoke-direct {p0, v3, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCBRule(III)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v3

    .line 3262
    .local v3, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/ss/CallBarringData;->setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    .line 3264
    .end local v3    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_b
    return-object v1

    .line 3268
    .end local v2    # "matched":Z
    :cond_c
    new-instance v2, Lcom/sec/internal/ims/ss/CallBarringData;

    invoke-direct {v2}, Lcom/sec/internal/ims/ss/CallBarringData;-><init>()V

    .line 3269
    .local v2, "ruleset":Lcom/sec/internal/ims/ss/CallBarringData;
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallBarringRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v3

    .line 3270
    .local v3, "rule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v2, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    .line 3271
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/CallBarringData;->setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    .line 3273
    return-object v2
.end method

.method protected getCbURL()Ljava/lang/String;
    .locals 5

    .line 3604
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const-string v1, "%22%5D"

    const-string v2, "/cp:ruleset/cp:rule%5B@id=%22"

    const/16 v3, 0x69

    if-ne v0, v3, :cond_1

    .line 3605
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v0, :cond_2

    .line 3606
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getMatchedMediaForCB(Lcom/sec/internal/ims/ss/CallBarringData;Lcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    .line 3607
    .local v0, "m":Lcom/sec/internal/ims/ss/MEDIA;
    if-eqz v0, :cond_0

    .line 3608
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 3609
    invoke-virtual {v2, v4, v0}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    iget-object v2, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3608
    return-object v1

    .line 3612
    .end local v0    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    :cond_0
    goto :goto_0

    .line 3614
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v0, :cond_2

    .line 3615
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getMatchedMediaForCB(Lcom/sec/internal/ims/ss/CallBarringData;Lcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v0

    .line 3616
    .restart local v0    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    if-eqz v0, :cond_2

    .line 3617
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 3618
    invoke-virtual {v2, v4, v0}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    iget-object v2, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3617
    return-object v1

    .line 3624
    .end local v0    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbRuleId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getCfRuleId(I)Ljava/lang/String;
    .locals 3
    .param p1, "condition"    # I

    .line 3547
    const-string v0, ""

    .line 3549
    .local v0, "ruleId":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x6

    if-eq p1, v1, :cond_0

    .line 3564
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cfu:Ljava/lang/String;

    goto :goto_0

    .line 3560
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cfni:Ljava/lang/String;

    .line 3561
    goto :goto_0

    .line 3554
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cfnrc:Ljava/lang/String;

    .line 3555
    goto :goto_0

    .line 3557
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cfnr:Ljava/lang/String;

    .line 3558
    goto :goto_0

    .line 3551
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->cfb:Ljava/lang/String;

    .line 3552
    nop

    .line 3567
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v1, v1, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-eqz v1, :cond_4

    .line 3568
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/MEDIA;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 3569
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_video"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3573
    :cond_4
    return-object v0
.end method

.method protected getCfRuleSet()Lcom/sec/internal/ims/ss/CallForwardingData;
    .locals 13

    .line 3070
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3072
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v1, 0x0

    .line 3073
    .local v1, "changes_need":Z
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    const/4 v3, 0x2

    const/4 v4, 0x6

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x5

    const/4 v8, 0x0

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-eq v2, v7, :cond_c

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-eq v2, v6, :cond_c

    .line 3076
    const/4 v2, 0x0

    .line 3078
    .local v2, "CFCache":Lcom/sec/internal/ims/ss/CallForwardingData;
    :try_start_0
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ss/CallForwardingData;->clone()Lcom/sec/internal/ims/ss/CallForwardingData;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v7

    .line 3081
    goto :goto_0

    .line 3079
    :catch_0
    move-exception v7

    .line 3080
    .local v7, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v7}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 3083
    .end local v7    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_0
    iget-object v7, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 3084
    .local v9, "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    if-eqz v11, :cond_0

    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_0

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_0

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_0

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->VIVACOM_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_0

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_0

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_0

    .line 3086
    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->clear()V

    .line 3089
    :cond_0
    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v11, v11, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v12, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v12, v12, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v11, v12, :cond_6

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v11, :cond_1

    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v12, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v12, v12, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3090
    invoke-direct {p0, v12}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->BEELINE_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v11, :cond_6

    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    sget-object v12, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    .line 3091
    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 3092
    :cond_1
    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v11, v5, :cond_2

    .line 3093
    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v10, v11, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3094
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    iput-object v11, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_2

    .line 3095
    :cond_2
    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v11, v10, :cond_3

    .line 3096
    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v10, v11, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3097
    iget-object v10, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_4

    .line 3098
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    iput-object v11, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    goto :goto_2

    .line 3101
    :cond_3
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput-boolean v8, v10, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3102
    iget-object v10, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v10, v10, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v10, v6, :cond_4

    .line 3103
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    const-string v11, ""

    iput-object v11, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3106
    :cond_4
    :goto_2
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iput v11, v10, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3108
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_5

    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3109
    const-string/jumbo v11, "sip:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    const-string/jumbo v11, "tel:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3110
    const-string/jumbo v11, "voicemail:"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 3111
    iget-object v10, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, v9, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {p0, v11}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 3114
    :cond_5
    const/4 v1, 0x1

    .line 3116
    .end local v9    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_6
    goto/16 :goto_1

    .line 3118
    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-nez v6, :cond_8

    if-ne v1, v10, :cond_8

    .line 3119
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_8

    .line 3120
    return-object v2

    .line 3124
    :cond_8
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v7}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v7

    invoke-virtual {v2, v6, v7}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v6

    if-nez v6, :cond_9

    .line 3125
    iget v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v7, "UtServiceModule"

    const-string v9, "CF rule is not present. Make new rule."

    invoke-static {v7, v6, v9}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 3126
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iget-object v10, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v10, v10, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-direct {p0, v6, v7, v9, v10}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCFRule(IIILjava/lang/String;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v6

    .line 3127
    .local v6, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/ss/CallForwardingData;->setRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V

    .line 3128
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v7, :cond_9

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v7, v4, :cond_9

    .line 3129
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-direct {p0, v5, v4, v7, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeCFRule(IIILjava/lang/String;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v4

    .line 3130
    .local v4, "r_nreach":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v5, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3134
    .end local v4    # "r_nreach":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .end local v6    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_9
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_a

    .line 3135
    iput v8, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    goto :goto_3

    .line 3136
    :cond_a
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v4, v3, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    if-lez v3, :cond_b

    .line 3137
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    iput v3, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 3140
    :cond_b
    :goto_3
    return-object v2

    .line 3143
    .end local v2    # "CFCache":Lcom/sec/internal/ims/ss/CallForwardingData;
    :cond_c
    new-instance v2, Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-direct {v2}, Lcom/sec/internal/ims/ss/CallForwardingData;-><init>()V

    .line 3144
    .local v2, "ruleset":Lcom/sec/internal/ims/ss/CallForwardingData;
    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-eq v9, v7, :cond_e

    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v9, v6, :cond_d

    goto :goto_4

    .line 3172
    :cond_d
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v4

    .line 3173
    .local v4, "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    .line 3174
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/ss/CallForwardingData;->setRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V

    goto :goto_7

    .line 3145
    .end local v4    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_e
    :goto_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    .line 3146
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5
    if-gt v6, v5, :cond_10

    .line 3147
    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v9, v7, :cond_f

    if-nez v6, :cond_f

    .line 3148
    goto :goto_6

    .line 3150
    :cond_f
    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v9

    invoke-virtual {p0, v6, v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v9

    .line 3151
    .restart local v9    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v10, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3146
    .end local v9    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 3154
    .end local v6    # "i":I
    :cond_10
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_11

    .line 3155
    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v4

    .line 3156
    .restart local v4    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v5, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3159
    .end local v4    # "rule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_11
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v4, :cond_12

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v4

    if-eqz v4, :cond_14

    .line 3160
    :cond_12
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v4, :cond_13

    .line 3161
    iput v8, v4, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 3163
    :cond_13
    iput v8, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 3165
    :cond_14
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    if-lez v4, :cond_15

    .line 3166
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    iput v4, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    goto :goto_7

    .line 3167
    :cond_15
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v4, :cond_16

    iget v4, v4, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    if-lez v4, :cond_16

    .line 3168
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget v4, v4, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    iput v4, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 3177
    :cond_16
    :goto_7
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_17

    .line 3178
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v3, :cond_18

    .line 3179
    iput v8, v3, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    goto :goto_8

    .line 3181
    :cond_17
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v4, v3, :cond_18

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    if-lez v3, :cond_18

    .line 3182
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    iput v3, v2, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 3184
    :cond_18
    :goto_8
    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 3186
    return-object v2
.end method

.method protected getCfURL()Ljava/lang/String;
    .locals 8

    .line 3577
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3578
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    goto/16 :goto_0

    .line 3585
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    .line 3586
    const-string v1, "/NoReplyTimer"

    return-object v1

    .line 3589
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    const-string v2, "%22%5D"

    const-string v3, "/cp:ruleset/cp:rule%5B@id=%22"

    if-eqz v1, :cond_4

    .line 3590
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v1

    .line 3591
    .local v1, "media":Lcom/sec/internal/ims/ss/MEDIA;
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v4, v5, v1}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 3592
    .local v4, "cacheRuleId":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v5, :cond_2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_3

    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v5, v6, v1}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v7, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/ss/CallForwardingData;->isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 3593
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v7, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v5

    iget-object v4, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 3595
    :cond_3
    if-eqz v4, :cond_4

    .line 3596
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 3600
    .end local v1    # "media":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v4    # "cacheRuleId":Ljava/lang/String;
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCfRuleId(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 3579
    :cond_5
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_6

    .line 3580
    const-string v1, "?xmlns(ss=http://uri.etsi.org/ngn/params/xml/simservs/xcap)"

    return-object v1

    .line 3582
    :cond_6
    const-string v1, "?xmlns(cp=urn:ietf:params:xml:ns:common-policy)"

    return-object v1
.end method

.method protected getNetworkPreferredUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "number"    # Ljava/lang/String;

    .line 2047
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getPublicId(I)Ljava/lang/String;

    move-result-object v0

    .line 2049
    .local v0, "impu":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getPreferredUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v1

    .line 2050
    .local v1, "uriType":Lcom/sec/ims/util/ImsUri$UriType;
    const/4 v2, 0x0

    .line 2051
    .local v2, "domain":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2052
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 2054
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v5

    .line 2056
    .local v5, "salesCode":Ljava/lang/String;
    const-string v6, "@"

    if-eqz v0, :cond_0

    .line 2057
    invoke-virtual {v0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 2058
    .local v7, "index":I
    if-lez v7, :cond_0

    .line 2059
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 2063
    .end local v7    # "index":I
    :cond_0
    const-string v7, "\\p{Z}|\\p{Space}"

    const-string v8, ""

    invoke-virtual {p1, v7, v8}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2065
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    const-string/jumbo v8, "tel:"

    if-ne v4, v7, :cond_2

    .line 2066
    const-string v7, "CHM"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "CBK"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 2067
    const-string v7, "CHC"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2068
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    goto/16 :goto_3

    .line 2069
    :cond_2
    const-string v7, "+"

    const-string v9, ";phone-context="

    if-eqz v2, :cond_8

    sget-object v10, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v1, v10, :cond_8

    .line 2070
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TELENOR_SWE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_7

    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    .line 2071
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v7

    if-nez v7, :cond_5

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v7, :cond_3

    goto :goto_0

    .line 2078
    :cond_3
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VODAFONE_QATAR:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v7, :cond_4

    .line 2079
    const-string v7, "+974"

    invoke-static {p1, v7}, Lcom/sec/internal/ims/ss/UtUtils;->makeInternationNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 2081
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 2072
    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->generate3GPPDomain()Ljava/lang/String;

    move-result-object v7

    .line 2073
    .local v7, "imsDomainName":Ljava/lang/String;
    if-eqz v7, :cond_6

    .line 2074
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 2076
    :cond_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2084
    .end local v7    # "imsDomainName":Ljava/lang/String;
    :cond_7
    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "sip:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2085
    const-string/jumbo v6, "phone"

    invoke-virtual {v3, v6}, Lcom/sec/ims/util/ImsUri;->setUserParam(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 2087
    :cond_8
    invoke-virtual {p1, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 2088
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_9

    .line 2089
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ";phone-context=+65"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    .line 2090
    :cond_9
    if-eqz v2, :cond_b

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SOFTBANK:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_a

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_b

    .line 2091
    :cond_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    .line 2092
    :cond_b
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SMART_CAMBODIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_c

    .line 2093
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+855"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-virtual {p1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 2094
    :cond_c
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->EASTLINK:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_e

    .line 2095
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v9, 0xb

    if-ne v6, v9, :cond_d

    .line 2096
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 2097
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xa

    if-ne v6, v7, :cond_10

    .line 2098
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 2100
    :cond_e
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_f

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_f

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_10

    .line 2101
    :cond_f
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->generate3GPPDomain()Ljava/lang/String;

    move-result-object v6

    .line 2102
    .local v6, "imsDomainName":Ljava/lang/String;
    if-eqz v6, :cond_10

    .line 2103
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2107
    .end local v6    # "imsDomainName":Ljava/lang/String;
    :cond_10
    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2110
    :goto_3
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6
.end method

.method protected getPreferredUriType()Lcom/sec/ims/util/ImsUri$UriType;
    .locals 2

    .line 2038
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfUriType:Ljava/lang/String;

    const-string v1, "TEL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2039
    sget-object v0, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    return-object v0

    .line 2042
    :cond_0
    sget-object v0, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    return-object v0
.end method

.method public handleEpdgAvailabilityChanged(Z)V
    .locals 3
    .param p1, "isEpdgAvailable"    # Z

    .line 2215
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleEpdgAvailabilityChanged: to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2216
    if-nez p1, :cond_0

    .line 2217
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConnection()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2218
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2219
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2220
    return-void

    .line 2223
    :cond_0
    return-void
.end method

.method public handlePdnIntent(II)V
    .locals 6
    .param p1, "failCause"    # I
    .param p2, "state"    # I

    .line 2168
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    if-eqz v0, :cond_7

    const/4 v0, -0x1

    if-ne p2, v0, :cond_7

    .line 2169
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2171
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    const-string v3, "UtServiceModule"

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    :cond_0
    if-nez p1, :cond_1

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnRetryCounter:I

    if-gt v1, v2, :cond_1

    .line 2172
    add-int/2addr v1, v2

    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnRetryCounter:I

    .line 2173
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CTC pdn failed, retry: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnRetryCounter:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2174
    return-void

    .line 2182
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x2

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    :cond_2
    const/16 v1, 0x37

    if-eq p1, v1, :cond_6

    const/16 v1, 0x26

    if-ne p1, v1, :cond_3

    goto :goto_1

    .line 2193
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    const/16 v1, 0x1b

    if-ne p1, v1, :cond_4

    .line 2194
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "Vodafone UK returns MISSING_UNKNOWN_APN for non VoLTE SIM."

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2195
    const/16 p1, 0x21

    .line 2198
    :cond_4
    const/16 v1, 0x21

    const/16 v2, 0xc

    if-ne p1, v1, :cond_5

    .line 2199
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v5, "This SIM is not subscribed for xcap"

    invoke-static {v3, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2200
    const/16 v1, 0x193

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->pdnIntentMessage:Landroid/os/Message;

    goto :goto_0

    .line 2202
    :cond_5
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v5, "Disconnect xcap pdn"

    invoke-static {v3, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2203
    const/16 v1, 0x1f7

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->pdnIntentMessage:Landroid/os/Message;

    .line 2206
    :goto_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    .line 2207
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2208
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2209
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->pdnIntentMessage:Landroid/os/Message;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 2210
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->pdnIntentMessage:Landroid/os/Message;

    goto :goto_2

    .line 2184
    :cond_6
    :goto_1
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v5, "MULTI_CONN_TO_SAME_PDN_NOT_ALLOWED or NETWORK_FAILURE need retry."

    invoke-static {v3, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2185
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1502(Lcom/sec/internal/ims/ss/UtServiceModule;Z)Z

    .line 2186
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2187
    const/16 v1, 0x64

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 2188
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    const-wide/16 v3, 0x3e8

    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2189
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x5dc

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2190
    return-void

    .line 2212
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_7
    :goto_2
    return-void
.end method

.method protected hasConnection()Z
    .locals 3

    .line 2128
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2129
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getPdnType()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    .line 2131
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnType:I

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPdnListener:Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    return v0
.end method

.method protected init(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1233
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 1234
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mResponseState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 1236
    iput p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    .line 1237
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$302(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/imsservice/PdnController;

    .line 1238
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 1240
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 1241
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->registerListener(Lcom/sec/ims/IImsRegistrationListener;I)V

    .line 1242
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->registerAirplaneModeObserver()V

    .line 1244
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    .line 1245
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPendingRequests:Ljava/util/List;

    .line 1247
    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1248
    return-void
.end method

.method public isForbidden()Z
    .locals 1

    .line 2235
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mForce403Error:Z

    return v0
.end method

.method protected isTerminalRequest()Z
    .locals 7

    .line 1920
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1921
    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const/4 v2, 0x0

    const-string/jumbo v3, "ss_clip_clir_by_network"

    invoke-static {v0, v1, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 1922
    .local v0, "clipClir":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1923
    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const/4 v4, 0x1

    const-string/jumbo v5, "ss_callbarring_by_network"

    invoke-static {v1, v3, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    .line 1924
    .local v1, "cb":I
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1925
    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v3

    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v6, "ss_callwaiting_by_network"

    invoke-static {v3, v5, v6, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v3

    .line 1927
    .local v3, "cw":I
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtUtils;->isCallBarringType(I)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1928
    if-nez v1, :cond_0

    move v2, v4

    :cond_0
    return v2

    .line 1929
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v6, 0x72

    if-eq v5, v6, :cond_5

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v6, 0x73

    if-ne v5, v6, :cond_2

    goto :goto_0

    .line 1932
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v6, 0x6a

    if-lt v5, v6, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v6, 0x6d

    if-gt v5, v6, :cond_4

    .line 1934
    if-nez v0, :cond_3

    move v2, v4

    :cond_3
    return v2

    .line 1937
    :cond_4
    return v2

    .line 1931
    :cond_5
    :goto_0
    if-nez v3, :cond_6

    move v2, v4

    :cond_6
    return v2
.end method

.method protected makeHeader()Ljava/util/HashMap;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3628
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 3629
    .local v0, "header":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtConfigData;->nafServer:Ljava/lang/String;

    const-string v2, "Host"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3630
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtUtils;->getAccpetEncoding(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Accept-Encoding"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3631
    const-string v1, "Accept"

    const-string v2, "*/*"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3632
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtConfigData;->impu:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X-3GPP-Intended-Identity"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3634
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 3635
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v2

    const-string v3, "User-Agent"

    if-eqz v2, :cond_0

    .line 3636
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " 3gpp-gba"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 3638
    :cond_0
    const-string v2, "3gpp-gba"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3643
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isPutRequest()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3644
    const-string v2, "Content-Type"

    const-string v3, "application/xcap-el+xml"

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3647
    :cond_1
    return-object v0
.end method

.method protected makeHttpParams()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 12

    .line 3778
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 3779
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v1, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;-><init>()V

    .line 3780
    .local v1, "requestParams":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeHeader()Ljava/util/HashMap;

    move-result-object v2

    .line 3782
    .local v2, "header":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSocketFactory:Ljavax/net/SocketFactory;

    if-eqz v3, :cond_0

    .line 3783
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setSocketFactory(Ljavax/net/SocketFactory;)V

    .line 3786
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    if-eqz v3, :cond_3

    .line 3787
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtFeatureData;->ip_version:I

    if-lez v3, :cond_2

    .line 3788
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-nez v3, :cond_1

    .line 3789
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    iput v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    .line 3791
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/DnsController;

    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    iget v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mLocalAddress:Ljava/net/InetAddress;

    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mDnsAddresses:Ljava/util/List;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget v10, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->ip_version:I

    const/4 v11, 0x1

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/util/httpclient/DnsController;-><init>(IILandroid/net/Network;Ljava/net/InetAddress;Ljava/util/List;IZ)V

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    goto :goto_0

    .line 3793
    :cond_2
    new-instance v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$3;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$3;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setDns(Lcom/squareup/okhttp/Dns;)V

    .line 3808
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtCallback:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setCallback(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;)V

    .line 3809
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setHeaders(Ljava/util/Map;)V

    .line 3811
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isPutRequest()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 3812
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->PUT:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setMethod(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;)V

    .line 3813
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->updateUtDetailInfo()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>([B)V

    .line 3814
    .local v3, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPostBody(Lcom/sec/internal/ims/util/httpclient/HttpPostBody;)V

    .line 3815
    .end local v3    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_1

    .line 3816
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;->GET:Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setMethod(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$Method;)V

    .line 3819
    :goto_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->makeUri()Ljava/lang/String;

    move-result-object v3

    .line 3820
    .local v3, "url":Ljava/lang/String;
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUrl(Ljava/lang/String;)V

    .line 3821
    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPhoneId(I)V

    .line 3822
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtConfigData;->username:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 3823
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtConfigData;->impu:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUserName(Ljava/lang/String;)V

    goto :goto_2

    .line 3825
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtConfigData;->username:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUserName(Ljava/lang/String;)V

    .line 3827
    :goto_2
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtConfigData;->passwd:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setPassword(Ljava/lang/String;)V

    .line 3828
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->support_tls:Z

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUseTls(Z)V

    .line 3830
    const-wide/16 v4, 0x2710

    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setConnectionTimeout(J)V

    .line 3831
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_6

    .line 3832
    const-wide/16 v4, 0x7d0

    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setReadTimeout(J)V

    goto :goto_3

    .line 3834
    :cond_6
    invoke-virtual {v1, v4, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setReadTimeout(J)V

    .line 3837
    :goto_3
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->ip_version:I

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setIpVersion(I)V

    .line 3839
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x1

    if-ne v0, v4, :cond_9

    .line 3840
    const/4 v4, 0x0

    .line 3841
    .local v4, "proxyAddress":Ljava/lang/String;
    const/16 v6, 0x50

    .line 3842
    .local v6, "proxyPort":I
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mApn:Lcom/sec/internal/ims/ss/ApnSettings;

    if-eqz v7, :cond_7

    .line 3843
    invoke-virtual {v7}, Lcom/sec/internal/ims/ss/ApnSettings;->getProxyAddress()Ljava/lang/String;

    move-result-object v4

    .line 3844
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mApn:Lcom/sec/internal/ims/ss/ApnSettings;

    invoke-virtual {v7}, Lcom/sec/internal/ims/ss/ApnSettings;->getProxyPort()I

    move-result v6

    .line 3846
    :cond_7
    sget-object v7, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    .line 3849
    .local v7, "proxy":Ljava/net/Proxy;
    :try_start_0
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_8

    .line 3850
    const-string v8, "UtServiceModule"

    iget v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "proxyAddress : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " ProxyPort : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3851
    new-instance v8, Ljava/net/Proxy;

    sget-object v9, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v10, Ljava/net/InetSocketAddress;

    iget-object v11, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNetwork:Landroid/net/Network;

    .line 3852
    invoke-virtual {v11, v4}, Landroid/net/Network;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v11

    invoke-direct {v10, v11, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {v8, v9, v10}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v8

    .line 3856
    :cond_8
    goto :goto_4

    .line 3854
    :catch_0
    move-exception v8

    .line 3855
    .local v8, "e":Ljava/net/UnknownHostException;
    invoke-virtual {v8}, Ljava/net/UnknownHostException;->printStackTrace()V

    .line 3858
    .end local v8    # "e":Ljava/net/UnknownHostException;
    :goto_4
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setProxy(Ljava/net/Proxy;)V

    .line 3859
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUseProxy(Z)V

    .line 3862
    .end local v4    # "proxyAddress":Ljava/lang/String;
    .end local v6    # "proxyPort":I
    .end local v7    # "proxy":Ljava/net/Proxy;
    :cond_9
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_a

    .line 3863
    sget-object v4, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    .line 3864
    .local v4, "proxy":Ljava/net/Proxy;
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setProxy(Ljava/net/Proxy;)V

    .line 3865
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;->setUseProxy(Z)V

    .line 3868
    .end local v4    # "proxy":Ljava/net/Proxy;
    :cond_a
    return-object v1
.end method

.method public makeUri()Ljava/lang/String;
    .locals 9

    .line 3651
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3652
    .local v0, "uri":Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 3653
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->nafPort:I

    const/16 v3, 0x1bb

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->support_tls:Z

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SPARK:Lcom/sec/internal/ims/util/Mno;

    aput-object v4, v2, v3

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 3656
    :cond_0
    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 3654
    :cond_1
    :goto_0
    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3659
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->nafServer:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3660
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->nafPort:I

    const/16 v3, 0x50

    if-eq v2, v3, :cond_2

    .line 3661
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3662
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->nafPort:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3665
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->xcapRootUri:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 3666
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->xcapRootUri:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3669
    :cond_3
    const-string v2, "/simservs.ngn.etsi.org/users/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3670
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtConfigData;->impu:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3671
    const-string v2, "/simservs.xml"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3673
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const-string v3, "/~~/simservs/ss:outgoing-communication-barring"

    const-string v4, "/~~/simservs/outgoing-communication-barring"

    const-string v5, "/~~/simservs/ss:incoming-communication-barring"

    const-string v6, "/~~/simservs/incoming-communication-barring"

    const-string v7, "/~~/simservs/ss:communication-diversion"

    const-string v8, "/~~/simservs/communication-diversion"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_8

    .line 3676
    :pswitch_0
    const-string v2, "/~~/simservs/communication-waiting"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3677
    goto/16 :goto_8

    .line 3753
    :pswitch_1
    const-string v2, "/~~/terminating-identity-presentation-restriction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 3749
    :pswitch_2
    const-string v2, "/~~/terminating-identity-presentation"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3750
    goto/16 :goto_8

    .line 3740
    :pswitch_3
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TIM_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VINAPHONE:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->MTN_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CLARO_PUERTO:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_4

    goto :goto_2

    .line 3744
    :cond_4
    const-string v2, "/~~/originating-identity-presentation-restriction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3746
    goto/16 :goto_8

    .line 3742
    :cond_5
    :goto_2
    const-string v2, "/~~/simservs/originating-identity-presentation-restriction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 3731
    :pswitch_4
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TIM_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_7

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VINAPHONE:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_7

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->MTN_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_7

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CLARO_PUERTO:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_6

    goto :goto_3

    .line 3735
    :cond_6
    const-string v2, "/~~/originating-identity-presentation"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3737
    goto/16 :goto_8

    .line 3733
    :cond_7
    :goto_3
    const-string v2, "/~~/simservs/originating-identity-presentation"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_8

    .line 3720
    :pswitch_5
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_8

    .line 3721
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 3723
    :cond_8
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3725
    :goto_4
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->isCBSingleElement:Z

    if-eqz v2, :cond_f

    .line 3726
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3703
    :pswitch_6
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_9

    .line 3704
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3706
    :cond_9
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3708
    goto :goto_8

    .line 3710
    :pswitch_7
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_a

    .line 3711
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 3713
    :cond_a
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3715
    :goto_5
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->isCBSingleElement:Z

    if-eqz v2, :cond_f

    .line 3716
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3696
    :pswitch_8
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_b

    .line 3697
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3699
    :cond_b
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3701
    goto :goto_8

    .line 3686
    :pswitch_9
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_d

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_c

    goto :goto_6

    .line 3689
    :cond_c
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 3687
    :cond_d
    :goto_6
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3691
    :goto_7
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    if-eqz v2, :cond_f

    .line 3692
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCfURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3679
    :pswitch_a
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_e

    .line 3680
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 3682
    :cond_e
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3684
    nop

    .line 3757
    :cond_f
    :goto_8
    const-string v2, "cp:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 3758
    .local v2, "cpIndex":I
    const-string/jumbo v3, "ss:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 3760
    .local v3, "ssIndex":I
    if-gtz v2, :cond_10

    if-lez v3, :cond_15

    .line 3761
    :cond_10
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    const/16 v5, 0x65

    const-string/jumbo v6, "xmlns(cp=urn:ietf:params:xml:ns:common-policy)"

    if-ne v1, v4, :cond_12

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v7, 0x5

    if-eq v4, v7, :cond_11

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v7, 0x4

    if-ne v4, v7, :cond_12

    :cond_11
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v4, v5, :cond_12

    .line 3762
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 3764
    :cond_12
    const-string v4, "?"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3765
    if-lez v2, :cond_13

    .line 3766
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3768
    :cond_13
    if-gtz v3, :cond_14

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_15

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v4, v5, :cond_15

    .line 3769
    :cond_14
    const-string/jumbo v4, "xmlns(ss=http://uri.etsi.org/ngn/params/xml/simservs/xcap)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3774
    :cond_15
    :goto_9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method protected onAirplaneModeChanged(I)V
    .locals 3
    .param p1, "airplaneMode"    # I

    .line 1988
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAirplaneModeChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1989
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1990
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1991
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1992
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->disconnectPdn()V

    goto :goto_0

    .line 1994
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->clearLastAuthInfo()V

    .line 1996
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mGetSrvDocAfterFlightModeOff:Z

    if-eqz v0, :cond_1

    .line 1997
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mGetSrvDocAfterFlightModeOff:Z

    .line 1998
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$400(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1999
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->querySimServDoc(I)I

    .line 2003
    :cond_1
    :goto_0
    return-void
.end method

.method protected parseSIBtarget([Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 11
    .param p1, "barringList"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/ss/CallBarringData$Rule;",
            ">;"
        }
    .end annotation

    .line 3190
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3191
    .local v0, "ruleList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/ss/CallBarringData$Rule;>;"
    if-nez p1, :cond_0

    .line 3192
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v2, "UtServiceModule"

    const-string v3, "Empty password"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3193
    return-object v0

    .line 3195
    :cond_0
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 3196
    .local v4, "tokens":Ljava/lang/String;
    new-instance v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    invoke-direct {v5}, Lcom/sec/internal/ims/ss/CallBarringData$Rule;-><init>()V

    .line 3197
    .local v5, "tempRule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    const-string v6, ","

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 3198
    .local v6, "tempTokenList":[Ljava/lang/String;
    aget-object v7, v6, v2

    iput-object v7, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    .line 3199
    iget-object v7, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/16 v8, 0xa

    iput v8, v7, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 3201
    iget-object v7, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    const/4 v8, 0x1

    aget-object v9, v6, v8

    invoke-static {v9}, Lcom/sec/internal/ims/ss/UtUtils;->cleanBarringNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3202
    iput-boolean v2, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    .line 3203
    iget-object v7, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v9, 0x2

    aget-object v9, v6, v9

    const-string/jumbo v10, "true"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    iput-boolean v9, v7, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 3204
    iget-object v7, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v9, v5, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v9, v9, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v8, 0x3

    :goto_1
    iput v8, v7, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 3205
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3195
    .end local v4    # "tokens":Ljava/lang/String;
    .end local v5    # "tempRule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .end local v6    # "tempTokenList":[Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3207
    :cond_2
    return-object v0
.end method

.method protected processTerminalRequest()V
    .locals 11

    .line 1737
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "process terminal request "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1738
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x72

    const/16 v3, 0x64

    const-string v4, "Telstra needs to connect xcap pdn for call waiting to check non VoLTE SIM."

    const-string v5, "enable_call_wait"

    const/4 v6, 0x1

    if-eq v0, v1, :cond_6

    const/16 v1, 0x73

    if-eq v0, v1, :cond_3

    const-string/jumbo v1, "ss_clir_pref"

    const-string/jumbo v3, "ss_clip_pref"

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    .line 1860
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no matched type "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1863
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1864
    .local v0, "error":Landroid/os/Bundle;
    const-string v1, "errorCode"

    invoke-virtual {v0, v1, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1865
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->failUtRequest(Landroid/os/Bundle;)V

    goto/16 :goto_3

    .line 1842
    .end local v0    # "error":Landroid/os/Bundle;
    :pswitch_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 1843
    .local v0, "clir":I
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v2, v3, v1, v0}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;I)V

    .line 1845
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    .line 1846
    goto/16 :goto_3

    .line 1783
    .end local v0    # "clir":I
    :pswitch_1
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1784
    .local v0, "clir":[I
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v3

    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v3, v5, v1, v4}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    aput v1, v0, v4

    .line 1787
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtUtils;->encodeClirResponse(I)I

    move-result v1

    aput v1, v0, v6

    .line 1788
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1789
    .local v1, "clirData":Landroid/os/Bundle;
    const-string/jumbo v3, "queryClir"

    invoke-virtual {v1, v3, v0}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 1790
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "terminal CLIR = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v0, v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1792
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Landroid/os/Bundle;)V

    .line 1794
    goto/16 :goto_3

    .line 1849
    .end local v0    # "clir":[I
    .end local v1    # "clirData":Landroid/os/Bundle;
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    .line 1850
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->enable:Z

    .line 1849
    invoke-static {v0, v1, v3, v2}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;I)V

    .line 1851
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    .line 1852
    goto/16 :goto_3

    .line 1797
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0, v1, v3, v6}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 1799
    .local v0, "status":I
    new-instance v1, Landroid/telephony/ims/ImsSsInfo;

    const-string v3, ""

    invoke-direct {v1, v0, v3}, Landroid/telephony/ims/ImsSsInfo;-><init>(ILjava/lang/String;)V

    .line 1800
    .local v1, "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1801
    .local v3, "clipData":Landroid/os/Bundle;
    const-string v4, "imsSsInfo"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1802
    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "terminal CLIP = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1804
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Landroid/os/Bundle;)V

    .line 1806
    goto/16 :goto_3

    .line 1829
    .end local v0    # "status":I
    .end local v1    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    .end local v3    # "clipData":Landroid/os/Bundle;
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->converteCbTypeToBitMask(I)I

    move-result v0

    .line 1832
    .local v0, "bit":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v1, v6, :cond_0

    move v4, v6

    :cond_0
    move v1, v4

    .line 1834
    .local v1, "activate":Z
    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-direct {p0, v2, v1, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setCbUserConfig(Lcom/sec/internal/ims/ss/MEDIA;ZI)V

    .line 1835
    sget-object v2, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-direct {p0, v2, v1, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setCbUserConfig(Lcom/sec/internal/ims/ss/MEDIA;ZI)V

    .line 1837
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    .line 1838
    goto/16 :goto_3

    .line 1759
    .end local v0    # "bit":I
    .end local v1    # "activate":Z
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v3, "ss_volte_cb_pref"

    invoke-static {v0, v1, v3, v4}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 1761
    .local v0, "voice":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v5, "ss_video_cb_pref"

    invoke-static {v1, v3, v5, v4}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    .line 1765
    .local v1, "video":I
    and-int v3, v0, v1

    .line 1766
    .local v3, "value":I
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->converteCbTypeToBitMask(I)I

    move-result v5

    .line 1768
    .local v5, "bit":I
    new-array v7, v6, [Landroid/os/Bundle;

    .line 1769
    .local v7, "callBarringList":[Landroid/os/Bundle;
    and-int v8, v3, v5

    if-ne v8, v5, :cond_1

    move v8, v6

    goto :goto_0

    :cond_1
    move v8, v4

    .line 1770
    .local v8, "status":Z
    :goto_0
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    .line 1771
    .local v9, "bundle":Landroid/os/Bundle;
    if-eqz v8, :cond_2

    goto :goto_1

    :cond_2
    move v6, v4

    :goto_1
    const-string/jumbo v10, "status"

    invoke-virtual {v9, v10, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1772
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const-string v10, "condition"

    invoke-virtual {v9, v10, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1773
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    const-string/jumbo v10, "serviceClass"

    invoke-virtual {v9, v10, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1774
    aput-object v9, v7, v4

    .line 1776
    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "terminal CallBarring "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v10, v10, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1778
    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 1780
    goto :goto_3

    .line 1812
    .end local v0    # "voice":I
    .end local v1    # "video":I
    .end local v3    # "value":I
    .end local v5    # "bit":I
    .end local v7    # "callBarringList":[Landroid/os/Bundle;
    .end local v8    # "status":Z
    .end local v9    # "bundle":Landroid/os/Bundle;
    :cond_3
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1813
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_4

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 1814
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_2
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v6, :cond_5

    iget-boolean v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    if-eqz v6, :cond_5

    .line 1815
    iget v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v2, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1816
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 1817
    return-void

    .line 1820
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->enable:Z

    .line 1821
    .local v2, "enable":Z
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v3, v4, v5, v2}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;Z)V

    .line 1823
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    .line 1824
    goto :goto_3

    .line 1741
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v1    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v2    # "enable":Z
    :cond_6
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1742
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_7

    iget-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    if-eqz v1, :cond_7

    .line 1743
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v2, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1744
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 1745
    return-void

    .line 1748
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1, v3, v5, v6}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v1

    .line 1751
    .local v1, "status":Z
    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "terminal CallWaiting "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1753
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Z)V

    .line 1755
    nop

    .line 1869
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v1    # "status":Z
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x66
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected processUtRequest()V
    .locals 10

    .line 1271
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    .line 1272
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->dequeueProfile()Lcom/sec/internal/ims/ss/UtProfile;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    .line 1273
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1274
    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1275
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    .line 1276
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    .line 1277
    iput v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtRetryCounter:I

    .line 1278
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    .line 1279
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNL:Z

    .line 1280
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    .line 1281
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedCfAll:Z

    .line 1282
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedMedia:Z

    .line 1283
    const/4 v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mMainCondition:I

    .line 1284
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsSuspended:Z

    .line 1285
    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsFailedBySuspended:Z

    .line 1288
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x199

    const-string v3, "UtServiceModule"

    const/16 v4, 0xc

    const-wide/16 v5, 0x64

    const/16 v7, 0x74

    if-ne v1, v7, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1, v7}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$400(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsGetSdBy404:Z

    if-nez v1, :cond_0

    .line 1290
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "No need to request GetSimservDoc"

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1291
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1292
    return-void

    .line 1295
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isForbidden()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1296
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "SS request is blocked by previous 403 error"

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1297
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0x193

    invoke-virtual {v0, v4, v1, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1298
    return-void

    .line 1301
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtUtils;->isCallBarringType(I)Z

    move-result v1

    const/16 v7, 0x1f7

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v8, 0x7

    if-ne v1, v8, :cond_2

    .line 1302
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "not support All CB over IMS. CSFB."

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1303
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v7, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1304
    return-void

    .line 1307
    :cond_2
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isRequestAvailable(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1308
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v7, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1309
    return-void

    .line 1312
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isInvalidUtRequest()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1313
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1314
    return-void

    .line 1317
    :cond_4
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 1319
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v8, :cond_5

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v8, :cond_6

    :cond_5
    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v8, v8, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v8}, Lcom/sec/internal/ims/ss/UtUtils;->isCallBarringType(I)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 1320
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "not support CB over IMS. CSFB."

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1321
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v7, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1322
    return-void

    .line 1325
    :cond_6
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->WIND_GREECE:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v7, :cond_7

    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->cacheExists()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isServiceActive()Z

    move-result v7

    if-nez v7, :cond_7

    .line 1326
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v7, "Service is disabled on network side"

    invoke-static {v3, v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1327
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1328
    return-void

    .line 1331
    :cond_7
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v7, v7, Lcom/sec/internal/ims/ss/UtFeatureData;->insertNewRule:Z

    if-nez v7, :cond_a

    .line 1332
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v8, 0x65

    if-ne v7, v8, :cond_8

    .line 1333
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    if-eqz v7, :cond_a

    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConditionOnCfCache()Z

    move-result v7

    if-nez v7, :cond_a

    .line 1334
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v7, "SS_PUT_CF request is blocked."

    invoke-static {v3, v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1335
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1336
    return-void

    .line 1338
    :cond_8
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v8, 0x69

    if-ne v7, v8, :cond_9

    .line 1339
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v7, :cond_a

    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConditionOnCbCache()Z

    move-result v7

    if-nez v7, :cond_a

    .line 1340
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v7, "SS_PUT_OCB request is blocked."

    invoke-static {v3, v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1341
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1342
    return-void

    .line 1344
    :cond_9
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v7, v7, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v8, 0x67

    if-ne v7, v8, :cond_a

    .line 1345
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    if-eqz v7, :cond_a

    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConditionOnCbCache()Z

    move-result v7

    if-nez v7, :cond_a

    .line 1346
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v7, "SS_PUT_ICB request is blocked."

    invoke-static {v3, v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1347
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4, v2, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1348
    return-void

    .line 1352
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    if-eqz v2, :cond_b

    .line 1353
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/ss/UtServiceModule;->getPublicId(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/sec/internal/ims/ss/UtConfigData;->impu:Ljava/lang/String;

    .line 1355
    :cond_b
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$900(Lcom/sec/internal/ims/ss/UtServiceModule;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 1356
    .local v2, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isTerminalRequest()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 1358
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    goto :goto_1

    .line 1359
    :cond_c
    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1360
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->processSpUtReqeust()V

    goto :goto_1

    .line 1362
    :cond_d
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v4

    if-nez v4, :cond_e

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v4

    if-nez v4, :cond_e

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v4, :cond_e

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1363
    :cond_e
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1000(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v4

    .line 1364
    .local v4, "phoneCnt":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v4, :cond_10

    .line 1365
    iget v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    if-eq v7, v8, :cond_f

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v8}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$100(Lcom/sec/internal/ims/ss/UtServiceModule;)Ljava/util/HashMap;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->hasConnection()Z

    move-result v8

    if-eqz v8, :cond_f

    .line 1366
    iget v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v9, "already connected on another slot"

    invoke-static {v3, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1367
    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v8}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$100(Lcom/sec/internal/ims/ss/UtServiceModule;)Ljava/util/HashMap;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->disconnectPdn()V

    .line 1364
    :cond_f
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1371
    .end local v4    # "phoneCnt":I
    .end local v7    # "i":I
    :cond_10
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v0, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 1374
    :goto_1
    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1375
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v4, 0x198

    const-wide/16 v5, 0x7ef4

    invoke-virtual {v3, v0, v4, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 1376
    return-void
.end method

.method protected query(Lcom/sec/internal/ims/ss/UtProfile;)V
    .locals 3
    .param p1, "profile"    # Lcom/sec/internal/ims/ss/UtProfile;

    .line 1261
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->enqueueProfile(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 1262
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsRunningRequest:Z

    if-eqz v0, :cond_0

    .line 1263
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "Other request is processing now..."

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1264
    return-void

    .line 1266
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->processUtRequest()V

    .line 1268
    return-void
.end method

.method public registerForUtEvent(Lcom/sec/ims/ss/IImsUtEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4314
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mListener:Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4315
    return-void
.end method

.method public registerSupplementaryServiceListener(Ljava/lang/String;)V
    .locals 3
    .param p1, "accountId"    # Ljava/lang/String;

    .line 4194
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    .line 4196
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneAccountId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->getClientId(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    .line 4197
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneService:Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftPhoneClientId:I

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSupplementaryServiceListener:Lcom/sec/vsim/attsoftphone/ISupplementaryServiceListener;

    invoke-interface {v0, v1, v2}, Lcom/sec/vsim/attsoftphone/ISoftphoneService;->registerSupplementaryServiceListener(ILcom/sec/vsim/attsoftphone/ISupplementaryServiceListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4201
    goto :goto_0

    .line 4199
    :catch_0
    move-exception v0

    .line 4200
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 4202
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public setForce403Error(Z)V
    .locals 0
    .param p1, "force403Error"    # Z

    .line 2239
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mForce403Error:Z

    .line 2240
    return-void
.end method

.method protected setImsCallWaiting()Z
    .locals 5

    .line 1972
    const/4 v0, 0x0

    .line 1974
    .local v0, "activate":Z
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    .line 1975
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v4, "volte_call_waiting_slot2"

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_0

    move v2, v3

    :cond_0
    move v0, v2

    goto :goto_0

    .line 1978
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v4, "volte_call_waiting"

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_2

    move v2, v3

    :cond_2
    move v0, v2

    .line 1981
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setImsCallWaiting(): activate="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UtServiceModule"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1982
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v3, "enable_call_wait"

    invoke-static {v1, v2, v3, v0}, Lcom/sec/ims/settings/UserConfiguration;->setUserConfig(Landroid/content/Context;ILjava/lang/String;Z)V

    .line 1984
    return v0
.end method

.method public setSrvDocAfterFlightModeOff(Z)V
    .locals 0
    .param p1, "getSrvDocAfterFlightModeOff"    # Z

    .line 4322
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mGetSrvDocAfterFlightModeOff:Z

    .line 4323
    return-void
.end method

.method public unbindSoftPhoneService()V
    .locals 3

    .line 4154
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    if-eqz v0, :cond_0

    .line 4155
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 4156
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    .line 4157
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/content/ServiceConnection;->onServiceDisconnected(Landroid/content/ComponentName;)V

    .line 4159
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "is bind"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSoftphoneBound:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4160
    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 17
    .param p1, "msg"    # Landroid/os/Message;

    .line 3873
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleMessage "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UtServiceModule"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3875
    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0xe

    const/16 v5, 0xc

    const/16 v6, 0x64

    const/4 v7, 0x0

    const/16 v8, 0xf

    if-eq v2, v5, :cond_3

    if-eq v2, v3, :cond_2

    if-eq v2, v8, :cond_0

    goto/16 :goto_4

    .line 3877
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1500(Lcom/sec/internal/ims/ss/UtServiceModule;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3878
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 3879
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2, v7}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1502(Lcom/sec/internal/ims/ss/UtServiceModule;Z)Z

    .line 3881
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->disconnectPdn()V

    goto :goto_0

    .line 3998
    :cond_2
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    .line 3999
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setForce403Error(Z)V

    .line 4000
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCapabilities(I)V

    .line 4001
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    goto/16 :goto_4

    .line 3884
    :cond_3
    :goto_0
    iget v2, v1, Landroid/os/Message;->arg1:I

    .line 3885
    .local v2, "errorCode":I
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/DnsController;->getNafAddrSize()I

    move-result v9

    .line 3886
    .local v9, "nafSize":I
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/DnsController;->getBsfAddrSize()I

    move-result v10

    .line 3888
    .local v10, "bsfSize":I
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v11}, Lcom/sec/internal/ims/ss/UtUtils;->isCallBarringType(I)Z

    move-result v11

    const-wide/16 v12, 0x7ef4

    const/16 v14, 0x198

    const/4 v15, 0x1

    if-eqz v11, :cond_4

    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v11, v11, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v6, 0x7

    if-ne v11, v6, :cond_4

    .line 3889
    iget v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string/jumbo v11, "performing CSFB for CB_BA_ALL, ignoring handling NAPTR IP type"

    invoke-static {v4, v6, v11}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 3890
    :cond_4
    iget-object v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    if-eqz v6, :cond_5

    iget v6, v6, Lcom/sec/internal/ims/ss/UtFeatureData;->ip_version:I

    const/4 v11, 0x3

    if-ne v6, v11, :cond_5

    iget v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    add-int/lit8 v11, v6, 0x1

    if-ge v11, v9, :cond_5

    .line 3892
    add-int/2addr v6, v15

    iput v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    .line 3893
    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mNafRetryCounter: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3895
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 3896
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v8, v14, v12, v13}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 3897
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 3898
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 3899
    goto/16 :goto_4

    .line 3902
    :cond_5
    :goto_1
    iget v6, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    .line 3903
    .local v6, "mno":Lcom/sec/internal/ims/util/Mno;
    move v11, v2

    .line 3905
    .local v11, "originErrorCode":I
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->TELEKOM_SVN:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v12, :cond_6

    const/16 v12, 0x194

    if-ne v2, v12, :cond_6

    .line 3906
    iget v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v13, "errorCode 404 is converted to 403"

    invoke-static {v4, v12, v13}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3907
    const/16 v2, 0x193

    .line 3910
    :cond_6
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v12, :cond_7

    const/16 v12, 0x1f7

    if-ne v2, v12, :cond_7

    .line 3911
    iget v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v13, "CHT: errorCode 503 is converted to 403"

    invoke-static {v4, v12, v13}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3912
    const/16 v2, 0x193

    .line 3915
    :cond_7
    iget-object v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    const/16 v13, 0x193

    if-eqz v12, :cond_9

    if-ne v2, v13, :cond_9

    iget-boolean v12, v12, Lcom/sec/internal/ims/ss/UtFeatureData;->isBlockUntilReboot:Z

    if-eqz v12, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isForbidden()Z

    move-result v12

    if-nez v12, :cond_9

    .line 3916
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 3917
    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v8, "By 403 Error, SS request will block"

    invoke-static {v4, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3918
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setForce403Error(Z)V

    .line 3919
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1400(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] set force CSFB by 403 Error "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 3920
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCapabilities(I)V

    .line 3921
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v4, :cond_8

    .line 3922
    const-wide/32 v7, 0xdbba00

    invoke-virtual {v0, v3, v7, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 3924
    :cond_8
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const-wide/16 v7, 0x96

    invoke-virtual {v3, v5, v13, v7, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 3925
    goto/16 :goto_4

    .line 3927
    :cond_9
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    if-eqz v3, :cond_a

    iget-boolean v3, v3, Lcom/sec/internal/ims/ss/UtFeatureData;->isCsfbWithImserror:Z

    if-eqz v3, :cond_a

    if-eq v2, v13, :cond_a

    .line 3928
    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "errorCode : "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " is converted to 403"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3930
    const/16 v2, 0x193

    .line 3933
    :cond_a
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-eqz v3, :cond_10

    .line 3934
    iget-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    if-eqz v3, :cond_f

    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v3, :cond_f

    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    add-int/2addr v3, v15

    if-lt v3, v9, :cond_b

    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    add-int/2addr v3, v15

    if-ge v3, v10, :cond_f

    .line 3936
    :cond_b
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 3937
    .local v3, "errMsg":Ljava/lang/String;
    iput-boolean v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    .line 3938
    iget v5, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v12, "UT connection failed."

    invoke-static {v4, v5, v12}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3940
    const/4 v5, 0x0

    .line 3941
    .local v5, "needRetry":Z
    const-string v12, "failed to connect"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_c

    const-string/jumbo v7, "xcap"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_c

    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    add-int/2addr v7, v15

    if-ge v7, v9, :cond_c

    .line 3942
    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v12, "UT NAF connection failed, retry to connect server after 100ms."

    invoke-static {v4, v7, v12}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3943
    iget v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    add-int/2addr v4, v15

    iput v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mNafRetryCounter:I

    .line 3944
    const/4 v5, 0x1

    goto :goto_2

    .line 3945
    :cond_c
    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_d

    const-string v7, "bsf"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_d

    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    add-int/2addr v7, v15

    if-ge v7, v10, :cond_d

    .line 3946
    iget v7, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v12, "UT BSF connection failed, retry to connect server after 100ms."

    invoke-static {v4, v7, v12}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3947
    iget v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    add-int/2addr v4, v15

    iput v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mBsfRetryCounter:I

    .line 3948
    const/4 v5, 0x1

    .line 3951
    :cond_d
    :goto_2
    if-eqz v5, :cond_e

    .line 3952
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 3953
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const-wide/16 v12, 0x7ef4

    invoke-virtual {v4, v8, v14, v12, v13}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 3954
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 3955
    const-wide/16 v7, 0x64

    const/16 v4, 0x64

    invoke-virtual {v0, v4, v7, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 3956
    return-void

    .line 3951
    .end local v3    # "errMsg":Ljava/lang/String;
    .end local v5    # "needRetry":Z
    :cond_e
    goto :goto_3

    .line 3958
    :cond_f
    iget-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mIsUtConnectionError:Z

    if-nez v3, :cond_10

    if-eq v11, v13, :cond_10

    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtRetryCounter:I

    const/4 v5, 0x2

    if-ge v3, v5, :cond_10

    .line 3959
    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v5, "CHN operator UT failed, retry to request SS again after 5000 ms."

    invoke-static {v4, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3960
    iget v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtRetryCounter:I

    add-int/2addr v3, v15

    iput v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mUtRetryCounter:I

    .line 3962
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 3963
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const-wide/16 v4, 0x7ef4

    invoke-virtual {v3, v8, v14, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 3964
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 3965
    const-wide/16 v3, 0x1388

    const/16 v5, 0x64

    invoke-virtual {v0, v5, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 3966
    return-void

    .line 3970
    :cond_10
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isPutRequest()Z

    move-result v3

    const-string v4, "errorMsg"

    const-string/jumbo v5, "originErrorCode"

    const-string v7, "errorCode"

    if-eqz v3, :cond_13

    .line 3971
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNL:Z

    .line 3972
    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    .line 3973
    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedCfAll:Z

    .line 3974
    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeparatedMedia:Z

    .line 3975
    const/4 v3, -0x1

    iput v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mMainCondition:I

    .line 3976
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 3977
    .local v3, "error":Landroid/os/Bundle;
    if-lez v2, :cond_11

    move v13, v2

    :cond_11
    invoke-virtual {v3, v7, v13}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3978
    invoke-virtual {v3, v5, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3979
    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v5, :cond_12

    .line 3980
    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .line 3981
    .local v5, "errStr":Ljava/lang/String;
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3983
    .end local v5    # "errStr":Ljava/lang/String;
    :cond_12
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->failUtRequest(Landroid/os/Bundle;)V

    .line 3984
    .end local v3    # "error":Landroid/os/Bundle;
    goto :goto_4

    .line 3985
    :cond_13
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 3986
    .restart local v3    # "error":Landroid/os/Bundle;
    if-lez v2, :cond_14

    move v13, v2

    :cond_14
    invoke-virtual {v3, v7, v13}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3987
    invoke-virtual {v3, v5, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3988
    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v5, :cond_15

    .line 3989
    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .line 3990
    .restart local v5    # "errStr":Ljava/lang/String;
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3993
    .end local v5    # "errStr":Ljava/lang/String;
    :cond_15
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->failUtRequest(Landroid/os/Bundle;)V

    .line 3996
    .end local v3    # "error":Landroid/os/Bundle;
    nop

    .line 4004
    .end local v2    # "errorCode":I
    .end local v6    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v9    # "nafSize":I
    .end local v10    # "bsfSize":I
    .end local v11    # "originErrorCode":I
    :goto_4
    return-void
.end method

.method protected updateConfig(Lcom/sec/internal/ims/ss/UtConfigData;Lcom/sec/internal/ims/ss/UtFeatureData;)V
    .locals 4
    .param p1, "config"    # Lcom/sec/internal/ims/ss/UtConfigData;
    .param p2, "feature"    # Lcom/sec/internal/ims/ss/UtFeatureData;

    .line 1941
    iget v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v1, "UtServiceModule"

    const-string v2, "Update Config Data"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1942
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    .line 1943
    iput-object p2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    .line 1944
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setImsCallWaiting()Z

    move-result v0

    .line 1945
    .local v0, "cwActivate":Z
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1400(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] mConfig = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mConfig:Lcom/sec/internal/ims/ss/UtConfigData;

    .line 1946
    invoke-virtual {v3}, Lcom/sec/internal/ims/ss/UtConfigData;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mFeature = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    .line 1947
    invoke-virtual {v3}, Lcom/sec/internal/ims/ss/UtFeatureData;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " cwActivate = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1945
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1948
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->needPdnRequestForCW:Z

    .line 1949
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isGetBeforePut:Z

    .line 1950
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1502(Lcom/sec/internal/ims/ss/UtServiceModule;Z)Z

    .line 1953
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->clearCachedSsData()V

    .line 1955
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setForce403Error(Z)V

    .line 1956
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1600(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    aput-boolean v1, v2, v3

    .line 1958
    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->removeMessages(I)V

    .line 1959
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateCapabilities(I)V

    .line 1960
    return-void
.end method

.method protected updateUtDetailInfo()Ljava/lang/String;
    .locals 7

    .line 2984
    const-string v0, ""

    .line 2985
    .local v0, "mBody":Ljava/lang/String;
    iget v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2987
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v3, 0x65

    const/16 v4, 0xff

    const-string v5, "UtServiceModule"

    const/4 v6, 0x1

    if-eq v2, v3, :cond_b

    const/16 v3, 0x67

    if-eq v2, v3, :cond_5

    const/16 v3, 0x69

    if-eq v2, v3, :cond_5

    const/16 v3, 0x6b

    if-eq v2, v3, :cond_4

    const/16 v3, 0x6d

    if-eq v2, v3, :cond_1

    const/16 v3, 0x73

    if-eq v2, v3, :cond_0

    goto/16 :goto_6

    .line 3046
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->enable:Z

    .line 3047
    const-string v3, "communication-waiting"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Ljava/lang/String;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3046
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 3048
    goto/16 :goto_6

    .line 3055
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VINAPHONE:Lcom/sec/internal/ims/util/Mno;

    const-string/jumbo v3, "originating-identity-presentation-restriction"

    if-ne v1, v2, :cond_3

    .line 3056
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v2, v6, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    invoke-static {v3, v6}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Ljava/lang/String;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 3059
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->support_ss:Z

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Ljava/lang/String;IZ)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 3050
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->enable:Z

    .line 3051
    const-string/jumbo v3, "originating-identity-presentation"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Ljava/lang/String;Z)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3050
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 3052
    goto/16 :goto_6

    .line 3025
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->noMediaForCB:Z

    if-eqz v2, :cond_6

    goto :goto_1

    .line 3027
    :cond_6
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_8

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v2, v3, :cond_8

    .line 3028
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    goto :goto_2

    .line 3026
    :cond_7
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v4, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3031
    :cond_8
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_9

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_9

    .line 3032
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    const-string v3, "Vodafone AU SMS barring"

    invoke-static {v5, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3033
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3036
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->isCBSingleElement:Z

    if-nez v2, :cond_a

    .line 3037
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 3038
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCbRuleSet(I)Lcom/sec/internal/ims/ss/CallBarringData;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/ss/UtUtils;->makeMultipleXml(Lcom/sec/internal/ims/ss/CallBarringData;ILcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3037
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 3040
    :cond_a
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3042
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    .line 3041
    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallBarringRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Lcom/sec/internal/ims/ss/CallBarringData$Rule;Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3040
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 3044
    goto/16 :goto_6

    .line 2989
    :cond_b
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-nez v2, :cond_c

    .line 2990
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v4, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    goto :goto_3

    .line 2991
    :cond_c
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_d

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v2, v3, :cond_d

    .line 2992
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v2, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 2995
    :cond_d
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-nez v2, :cond_e

    .line 2996
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 2997
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPreviousCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget v4, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    iput-object v3, v2, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    .line 2998
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "previous activated number set "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->number:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3002
    :cond_e
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    const/4 v3, 0x4

    if-eqz v2, :cond_12

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x5

    if-eq v2, v4, :cond_12

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v2, v3, :cond_f

    goto :goto_4

    .line 3007
    :cond_f
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x7

    if-ne v2, v4, :cond_10

    .line 3008
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    iget v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    .line 3009
    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtUtils;->makeNoReplyTimerXml(II)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3008
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 3010
    :cond_10
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_11

    iget-boolean v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mSeperatedCFNRY:Z

    if-nez v2, :cond_11

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_11

    .line 3011
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3012
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->support_ss:Z

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->timeSeconds:I

    invoke-static {v2, v4, v1, v6}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;ZLcom/sec/internal/ims/util/Mno;I)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3011
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 3015
    :cond_11
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    .line 3016
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCallForwardRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mFeature:Lcom/sec/internal/ims/ss/UtFeatureData;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/UtFeatureData;->support_ss:Z

    invoke-static {v2, v4, v1}, Lcom/sec/internal/ims/ss/UtUtils;->makeSingleXml(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;ZLcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3015
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 3004
    :cond_12
    :goto_4
    nop

    .line 3005
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->getCfRuleSet()Lcom/sec/internal/ims/ss/CallForwardingData;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/ss/UtUtils;->makeMultipleXml(Lcom/sec/internal/ims/ss/CallForwardingData;Lcom/sec/internal/ims/util/Mno;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v2

    .line 3004
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlCreator;->toXcapXml(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Ljava/lang/String;

    move-result-object v0

    .line 3019
    :goto_5
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v2, v3, :cond_13

    .line 3020
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPreviousCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->convertToMedia(I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->clear()V

    .line 3065
    :cond_13
    :goto_6
    iget v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Print Body : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3066
    return-object v0
.end method
