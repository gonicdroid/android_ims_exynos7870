.class public Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;
.super Landroid/os/Handler;
.source "ProvisionController.java"

# interfaces
.implements Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
.implements Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;


# static fields
.field protected static final EVENT_PAUSE:I = 0x6

.field protected static final EVENT_PROVISIONAPI_FAIL:I = 0x4

.field protected static final EVENT_PROVISIONAPI_SUCCESS:I = 0x3

.field protected static final EVENT_PROVISION_API:I = 0x1

.field protected static final EVENT_RESUME:I = 0x5

.field protected static final EVENT_STOP:I = 0x7

.field protected static final EVENT_UI_ACTIONS:I = 0x2

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private final DELAY:J

.field private final INTERNAL_WAITING:J

.field private final mAmbsPhoneStateListener:Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;

.field private final mContext:Landroid/content/Context;

.field private mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

.field private mHasUserDeleteAccount:Z

.field private mHasUserOptedIn:Z

.field private final mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

.field private mIfSteadyState:Z

.field private mLastSavedMessageIdAfterStop:I

.field private mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

.field private mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

.field private mNetworkChangeReceiver:Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;

.field private mNewUserOptInCase:I

.field private mPaused:Z

.field private mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;Landroid/telephony/TelephonyManager;)V
    .locals 5
    .param p1, "controller"    # Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "uicallback"    # Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;
    .param p5, "telephony"    # Landroid/telephony/TelephonyManager;

    .line 92
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 73
    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->INTERNAL_WAITING:J

    .line 74
    const-wide/16 v0, 0x2710

    iput-wide v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->DELAY:J

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 82
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    .line 84
    iput-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    .line 85
    iput-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    .line 86
    iput-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    .line 93
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    .line 94
    iput-object p4, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    .line 95
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    .line 96
    iput-object p5, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 97
    new-instance v2, Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;

    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3, p0, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;-><init>(Landroid/telephony/TelephonyManager;Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mAmbsPhoneStateListener:Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;

    .line 99
    iput v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 100
    iput-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    .line 101
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->initPrefenceValues()V

    .line 102
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->readNcHost()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->readNmsHost()Z

    move-result v0

    return v0
.end method

.method private displayOptIn(I)V
    .locals 4
    .param p1, "optInScreen"    # I

    .line 1047
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->hasShownPopupOptIn()Z

    move-result v0

    .line 1048
    .local v0, "hasShownPopUpOptIn":Z
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "displayOptIn: hasShownPopUpOptIn? : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 1051
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->isOOBE()Z

    move-result v2

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 1058
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: !isOOBE && UserHasOptedIn - impossible here"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1052
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    const-string/jumbo v3, "pop_up"

    invoke-interface {v2, p1, v3, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 1055
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveIfHasShownPopupOptIn(Z)V

    .line 1056
    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto :goto_2

    .line 1063
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->isOOBE()Z

    move-result v2

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v2, :cond_3

    goto :goto_1

    .line 1066
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: !OOBE && UserOptedIn"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1064
    :cond_4
    :goto_1
    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 1069
    :goto_2
    return-void
.end method

.method private handleProvisionEvent(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V
    .locals 10
    .param p1, "type"    # Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 466
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleProvisionEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_DELETE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 468
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->RESTART_SERVICE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    if-eqz v0, :cond_0

    .line 470
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 471
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage stop! Pending Message is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    return-void

    .line 474
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController$2;->$SwitchMap$com$sec$internal$ims$cmstore$ambs$provision$ProvisionHelper$ProvisionEventType:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string/jumbo v1, "opted in but not yet steady state"

    const-string v2, "No more chance. Show error screen"

    const-string v3, "User has NOT opted in or in the steady state"

    const-string v4, "empty CTN"

    const-string v5, "non_pop_up"

    const/4 v6, -0x1

    const/4 v7, 0x1

    const-string/jumbo v8, "pop_up"

    const/4 v9, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    .line 939
    :pswitch_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onMailBoxMigrationReset()V

    .line 940
    goto/16 :goto_4

    .line 907
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQUEST AUTH ZCODE TIMEOUT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getIsUserInputCtn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 909
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "Wrong CTN, clear user input"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->clearInvalidUserCtn()V

    .line 913
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isZCodeMax2Tries()Z

    move-result v0

    if-nez v0, :cond_2

    .line 914
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "isZCodeMax2Tries: false"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->increazeZCodeCounter()V

    .line 916
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto :goto_0

    .line 918
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "isZCodeMax2Tries: true"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeZCodeCounter()V

    .line 920
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-eqz v0, :cond_3

    .line 921
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "user opted in"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->AuthenticationError_ErrMsg2:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 923
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 922
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 925
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 926
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto :goto_0

    .line 929
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "NOT opted in"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 931
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 935
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->unregisterSmsReceiver()V

    .line 936
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->stopPhoneStateListener()V

    .line 937
    goto/16 :goto_4

    .line 903
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "LAST_RETRY_CREATE_ACCOUNT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->updateDelay(IJ)Z

    .line 905
    goto/16 :goto_4

    .line 888
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "RESTART_SERVICE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->stopProvisioningAPIs()V

    .line 893
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserOptedIn(Z)V

    .line 894
    iput v6, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 895
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerNetworkChangeReceiver()V

    .line 896
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerDataSmsReceiver()V

    .line 897
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->ordinal()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 898
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v5, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 900
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->initPrefenceValues()V

    .line 901
    goto/16 :goto_4

    .line 859
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "DELETE_ACCOUNT_SUCCESS"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 861
    .local v0, "oldCTN":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getSimImsi()Ljava/lang/String;

    move-result-object v1

    .line 862
    .local v1, "oldIMSI":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->hasUserOptedIn()Z

    move-result v2

    .line 864
    .local v2, "isOptin":Z
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getIsUserInputCtn()Z

    move-result v3

    .line 865
    .local v3, "isUserInputCTN":Z
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v4}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onCloudSyncWorkingStopped()V

    .line 866
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v4, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onUserDeleteAccount(Z)V

    .line 867
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->stopProvisioningAPIs()V

    .line 871
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveIfHasShownPopupOptIn(Z)V

    .line 872
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveSimImsi(Ljava/lang/String;)V

    .line 873
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v0, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserCtn(Ljava/lang/String;Z)V

    .line 874
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserOptedIn(Z)V

    .line 875
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 876
    iput v6, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 877
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 878
    sget-object v4, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v4

    invoke-direct {p0, v4, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 879
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->initPrefenceValues()V

    .line 880
    if-eqz v2, :cond_2d

    .line 884
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerDataSmsReceiver()V

    goto/16 :goto_4

    .line 849
    .end local v0    # "oldCTN":Ljava/lang/String;
    .end local v1    # "oldIMSI":Ljava/lang/String;
    .end local v2    # "isOptin":Z
    .end local v3    # "isUserInputCTN":Z
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "STOP_BACKUP_ERR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    if-eqz v0, :cond_4

    .line 851
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserDeleteAccount(Z)V

    .line 852
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onUserDeleteAccount(Z)V

    .line 854
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->StopBackupError_ErrMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 856
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 857
    goto/16 :goto_4

    .line 827
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "ACCESS_ERR"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isHUI6014Err()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 829
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveIfHUI6014Err(Z)V

    .line 831
    :cond_5
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_6

    .line 832
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 834
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 835
    :cond_6
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_7

    .line 836
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 838
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 837
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 840
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 841
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 843
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 844
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 843
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 847
    goto/16 :goto_4

    .line 792
    :pswitch_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "AUTH_ERR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    const/4 v0, 0x0

    .line 794
    .local v0, "isInputCTNWrong":Z
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isNoMoreChanceUserInputNumber()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 795
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "max 2 tries reached"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeUserInputNumberCount()V

    .line 797
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 798
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2, v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserCtn(Ljava/lang/String;Z)V

    .line 799
    const/4 v0, 0x1

    .line 801
    :cond_8
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v1, :cond_9

    .line 802
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "NOT opted in && NOT steady"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 804
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 805
    :cond_9
    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-eqz v1, :cond_b

    iget-boolean v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v1, :cond_b

    .line 806
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "Opted in && NOT steady"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->AuthenticationError_ErrMsg2:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 808
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    .line 807
    invoke-interface {v1, v2, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 810
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 811
    if-eqz v0, :cond_a

    .line 812
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->MsisdnEntry_ErrMsg6:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 813
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    .line 812
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 815
    :cond_a
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 819
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "steady state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->EVENT_AUTH_ZCODE_TIMEOUT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->removeMessages(I)V

    .line 821
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 822
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    .line 821
    invoke-interface {v1, v2, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 825
    goto/16 :goto_4

    .line 748
    .end local v0    # "isInputCTNWrong":Z
    :pswitch_8
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "PROVISION_ERR"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    const-string v1, "NOT TBS case"

    const-string v2, "TBS case. no error screen displayed"

    const-string v3, "Steady state"

    if-nez v0, :cond_e

    .line 750
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v4, "User NOT opted in"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_c

    .line 752
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "NOT steady state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 754
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 757
    :cond_c
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTbs()Z

    move-result v0

    if-nez v0, :cond_d

    .line 759
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 761
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 760
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    goto/16 :goto_4

    .line 764
    :cond_d
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserTbsRquired(Z)V

    goto/16 :goto_4

    .line 769
    :cond_e
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v4, "User opted in"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_f

    .line 771
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ProvisioningError_ErrMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 772
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 771
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 774
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 775
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 778
    :cond_f
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTbs()Z

    move-result v0

    if-nez v0, :cond_10

    .line 780
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 782
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 781
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    goto/16 :goto_4

    .line 785
    :cond_10
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserTbsRquired(Z)V

    .line 790
    goto/16 :goto_4

    .line 728
    :pswitch_9
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "CPS_PROVISION_SHUTDOWN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_11

    .line 730
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "NOT opted in && NOT steady state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 732
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 733
    :cond_11
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_12

    .line 734
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "opted in && NOT steady state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ProvisioningBlockedError_ErrMsg8:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 736
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 735
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 738
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 739
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 741
    :cond_12
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "steady state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 743
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 742
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 746
    goto/16 :goto_4

    .line 710
    :pswitch_a
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_INPUT_CTN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getIsUserInputCtn()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 716
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->clearInvalidUserCtn()V

    .line 718
    :cond_13
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isNoMoreChanceUserInputNumber()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 719
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto/16 :goto_4

    .line 723
    :cond_14
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "user still has a chance to input the number"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->MsisdnEntry_ErrMsg6:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 726
    goto/16 :goto_4

    .line 695
    :pswitch_b
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getIsUserInputCtn()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 696
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_INPUT_CTN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto/16 :goto_4

    .line 698
    :cond_15
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->readAndSaveSimInformation(Landroid/telephony/TelephonyManager;)V

    .line 699
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isZCodeMax2Tries()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 700
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->AUTH_ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 702
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->removeZCodeCounter()V

    goto/16 :goto_4

    .line 704
    :cond_16
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->increazeZCodeCounter()V

    .line 705
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_AUTH_ZCODE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 708
    goto/16 :goto_4

    .line 676
    :pswitch_c
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "ACCOUNT_NOT_ELIGIBLE"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_17

    .line 678
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 680
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 681
    :cond_17
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_18

    .line 682
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->EligibilityError_ErrMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 684
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 683
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 686
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 687
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 689
    :cond_18
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 690
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 689
    invoke-interface {v0, v1, v8, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 693
    goto/16 :goto_4

    .line 671
    :pswitch_d
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "READY_PAT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqRetireSession;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqRetireSession;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 673
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onProvisionReady()V

    .line 674
    goto/16 :goto_4

    .line 668
    :pswitch_e
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_RETIRE_SESSION"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    goto/16 :goto_4

    .line 664
    :pswitch_f
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_PAT case"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestPat;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestPat;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 666
    goto/16 :goto_4

    .line 656
    :pswitch_10
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_HUI_TOKEN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-nez v0, :cond_19

    .line 658
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "Steady State = true"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveIfSteadyState(Z)V

    .line 661
    :cond_19
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestHUIToken;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestHUIToken;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 662
    goto/16 :goto_4

    .line 649
    :pswitch_11
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_DELETE_ACCOUNT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserDeleteAccount(Z)V

    .line 651
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0, v7}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onUserDeleteAccount(Z)V

    .line 652
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestDeleteAccount;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 654
    goto/16 :goto_4

    .line 645
    :pswitch_12
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_CREATE_ACCOUNT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestCreateAccount;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 647
    goto/16 :goto_4

    .line 641
    :pswitch_13
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_GET_TC"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestTC;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 643
    goto/16 :goto_4

    .line 637
    :pswitch_14
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_ACCOUNT_ELIGIBILITY"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccountEligibility;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 639
    goto/16 :goto_4

    .line 633
    :pswitch_15
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_SERVICE_ACCOUNT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 635
    goto/16 :goto_4

    .line 622
    :pswitch_16
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isGcmReplacePolling()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 623
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "== begin initial sp settings =="

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->readNcNmsHost()V

    .line 625
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->initSharedPreference()V

    .line 626
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "== Finish initial sp settings =="

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    :cond_1a
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_SESSION_GEN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onChannelStateReset()V

    .line 630
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqSession;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 631
    goto/16 :goto_4

    .line 612
    :pswitch_17
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_ATS_TOKEN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->EVENT_AUTH_ZCODE_TIMEOUT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 614
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 615
    .local v0, "ZCODE_TIMEOUT_EVENT":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->removeMessages(ILjava/lang/Object;)V

    .line 616
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->unregisterSmsReceiver()V

    .line 617
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->stopPhoneStateListener()V

    .line 618
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqToken;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqToken;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 619
    goto/16 :goto_4

    .line 578
    .end local v0    # "ZCODE_TIMEOUT_EVENT":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    :pswitch_18
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "REQ_AUTH_ZCODE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->EVENT_AUTH_ZCODE_TIMEOUT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 580
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 581
    .local v0, "ZCODE_TIMEOUT":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->removeMessages(ILjava/lang/Object;)V

    .line 583
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v1

    .line 584
    .local v1, "bufferedCtn":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 585
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v2

    .line 584
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/AmbsUtils;->convertPhoneNumberToUserAct(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 587
    .local v2, "accountNumber":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 588
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Phone number == "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 592
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getNativeLine()Ljava/lang/String;

    move-result-object v2

    .line 593
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Phone number from DB == "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    :cond_1b
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3, v2, v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserCtn(Ljava/lang/String;Z)V

    goto :goto_1

    .line 598
    :cond_1c
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1e

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1e

    .line 599
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v4, "Phone number was changed!!"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->needToHandleSimSwap()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 601
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onRestartService()V

    .line 603
    :cond_1d
    return-void

    .line 606
    :cond_1e
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerSmsReceiver()V

    .line 607
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->EVENT_AUTH_ZCODE_TIMEOUT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v3

    const-wide/32 v4, 0xdbba0

    invoke-virtual {p0, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->updateDelay(IJ)Z

    .line 609
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqZCode;

    invoke-direct {v4, p0}, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqZCode;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/httpclient/HttpController;->execute(Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;)V

    .line 610
    goto/16 :goto_4

    .line 575
    .end local v0    # "ZCODE_TIMEOUT":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    .end local v1    # "bufferedCtn":Ljava/lang/String;
    .end local v2    # "accountNumber":Ljava/lang/String;
    :pswitch_19
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->startPhoneStateListener()V

    .line 576
    goto/16 :goto_4

    .line 558
    :pswitch_1a
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "CHK_PHONE_ACCOUNT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->readAndSaveSimInformation(Landroid/telephony/TelephonyManager;)V

    .line 560
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 561
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 560
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 562
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 563
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->MsisdnEntry_ErrMsg6:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 564
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    .line 563
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_4

    .line 570
    :cond_1f
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "CTN was successfully read"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHECK_PHONE_STATE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 573
    goto/16 :goto_4

    .line 476
    :pswitch_1b
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "CHK_INITIAL_STATE"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerNetworkChangeReceiver()V

    .line 479
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerDataSmsReceiver()V

    .line 480
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isGcmReplacePolling()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 481
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerConfigurationObserver()V

    .line 483
    :cond_20
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->isSimOrCtnChanged(Landroid/telephony/TelephonyManager;)Z

    move-result v0

    if-nez v0, :cond_2c

    .line 484
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->isOOBE()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 485
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto/16 :goto_3

    .line 493
    :cond_21
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveAppVer(Ljava/lang/String;)V

    .line 496
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->hasShownPopupOptIn()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    if-nez v0, :cond_23

    .line 498
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "has shown popup before, will not bother user and server, non_popup screen : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    if-eqz v0, :cond_22

    .line 503
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto :goto_2

    .line 505
    :cond_22
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 508
    :goto_2
    return-void

    .line 511
    :cond_23
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->isRetryTimesFinished()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 512
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "isRetryTimesFinished"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    if-eqz v0, :cond_24

    .line 515
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 517
    :cond_24
    return-void

    .line 520
    :cond_25
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v0

    .line 521
    .local v0, "lastFailApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-eqz v0, :cond_28

    .line 522
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "retryLastApi"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    instance-of v1, v0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/ReqZCode;

    if-eqz v1, :cond_26

    .line 524
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "in order to Auth Z code, register sms receiver"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->registerSmsReceiver()V

    .line 527
    :cond_26
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->retryLastApi(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)Z

    .line 529
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    if-eqz v1, :cond_27

    .line 530
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v9}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 532
    :cond_27
    return-void

    .line 535
    :cond_28
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getAtsToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 536
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 537
    return-void

    .line 540
    :cond_29
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getValidPAT()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 543
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    invoke-interface {v1, v2, v5, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 545
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 546
    return-void

    .line 549
    :cond_2a
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getValidPAT()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 550
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "PAT VALID"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onProvisionReady()V

    .line 552
    return-void

    .line 554
    :cond_2b
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "TODO"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    goto :goto_4

    .line 487
    .end local v0    # "lastFailApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :cond_2c
    :goto_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "isSimOrCtnChanged || OOBE || empty CTN"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->startOOBE()V

    .line 489
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveAppVer(Ljava/lang/String;)V

    .line 491
    return-void

    .line 944
    :cond_2d
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleUIEvent(Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;Ljava/lang/String;)V
    .locals 5
    .param p1, "screenName"    # Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;
    .param p2, "message"    # Ljava/lang/String;

    .line 343
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleUIEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " messge: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    if-nez p1, :cond_0

    .line 345
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "screenName is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    return-void

    .line 348
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController$2;->$SwitchMap$com$sec$internal$ims$cmstore$strategy$ATTCmStrategy$AttAmbsUIScreenNames:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "SteadyStateError - retry api"

    const/4 v2, 0x1

    const-string v3, "non_pop_up"

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 455
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LastScreen where user Stop backup: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    if-eqz v0, :cond_8

    .line 457
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto/16 :goto_1

    .line 440
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg11:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 442
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->increaseUserInputNumberCount()V

    .line 443
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserOptedIn(Z)V

    .line 444
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 445
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p2, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserCtn(Ljava/lang/String;Z)V

    .line 446
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHECK_PHONE_STATE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onFixedFlow(I)V

    goto/16 :goto_1

    .line 448
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "phone number null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg9:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 451
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_INPUT_CTN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 453
    goto/16 :goto_1

    .line 422
    :pswitch_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 423
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    invoke-interface {v0, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 425
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    .line 426
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v0

    .line 427
    .local v0, "api":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-eqz v0, :cond_2

    .line 428
    sget-object v2, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->retryApi(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    .line 430
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 431
    return-void

    .line 433
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "retry stack is empty"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 437
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 438
    goto/16 :goto_1

    .line 397
    .end local v0    # "api":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    :pswitch_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 398
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v2, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v2

    invoke-interface {v0, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 400
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 401
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isLastAPIRequestCreateAccount()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 402
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "HUIToken 6014 case"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 404
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto/16 :goto_1

    .line 406
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v0

    .line 407
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getLastFailedRequest()Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    move-result-object v0

    .line 408
    .local v0, "lastApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    if-eqz v0, :cond_4

    .line 409
    sget-object v2, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->retryApi(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    .line 411
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 412
    return-void

    .line 414
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "last api is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-direct {p0, v1, v4}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 417
    invoke-static {}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->getInstance()Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/callHandling/RetryStackAdapter;->clearRetryHistory()V

    .line 419
    .end local v0    # "lastApi":Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    goto/16 :goto_1

    .line 392
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 394
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_DELETE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 395
    goto/16 :goto_1

    .line 381
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->unregisterDataSmsReceiver()V

    .line 382
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserOptedIn(Z)V

    .line 383
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 384
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 385
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 387
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 388
    goto/16 :goto_1

    .line 351
    :pswitch_6
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->unregisterDataSmsReceiver()V

    .line 352
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveUserOptedIn(Z)V

    .line 353
    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg11:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 357
    iget v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNewUserOptInCase:I

    .line 358
    .local v0, "newUserOptInCase":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "newUserOptInCase: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    if-ne v0, v1, :cond_6

    .line 360
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error happened -> new user opt in. case: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getAtsToken()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 363
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "valid ATSToken"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_SESSION_GEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto :goto_0

    .line 366
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 368
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    goto :goto_1

    .line 369
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    if-ne v0, v1, :cond_7

    .line 370
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "DELETE: deleted or Z code timeout"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 372
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto :goto_1

    .line 374
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "OOBE"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 376
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 378
    nop

    .line 463
    .end local v0    # "newUserOptInCase":I
    :cond_8
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handlerUIonFailedProvisionAPI(Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    .line 1084
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handlerUIonFailedProvisionAPI: all failed APIs should go here. param: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    return-void
.end method

.method private handlerUIonSuccessProvisionAPI(Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;)V
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;

    .line 979
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handlerUIonSuccessProvisionAPI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestAccount;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->getApiName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    .line 981
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: request account API success"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    const-string v2, "HAP.REQACCOUNT.GET_TC"

    const-string v3, "HAP.REQACCOUNT.EXIST_USER"

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 1006
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handlerUIonSuccessProvisionAPI: User has NOT opted in: isOOBE?: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1008
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;->isOOBE()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " hasUserOptedIn: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1006
    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1011
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1012
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    .line 1011
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 1013
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->displayOptIn(I)V

    goto/16 :goto_1

    .line 1014
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    .line 1015
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1016
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWoTerms_PrmpMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1017
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    .line 1016
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 1018
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWoTerms_PrmpMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->displayOptIn(I)V

    goto/16 :goto_1

    .line 1019
    :cond_2
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    const-string v2, "HAP.REQACCOUNT.BINARY_SMS_PROVISIONED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1020
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWoTerms_PrmpMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1021
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    .line 1020
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 1022
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveIfHasShownPopupOptIn(Z)V

    .line 1023
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWoTerms_PrmpMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->displayOptIn(I)V

    goto/16 :goto_1

    .line 1024
    :cond_3
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    .line 1025
    const-string v2, "HAP.REQACCOUNT.GET_TBS_TC"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1026
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserTbsRquired(Z)V

    .line 1027
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWithTerms_PrmptMsg3:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1028
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    .line 1027
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 1029
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWithTerms_PrmptMsg3:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->displayOptIn(I)V

    goto/16 :goto_1

    .line 1031
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "illegal returned callflow name"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 984
    :cond_5
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v4, "handlerUIonSuccessProvisionAPI: User has opted in"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    .line 986
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 987
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: HAPPY_PATH_REQ_ACCOUNT_EXIST_USER"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto :goto_1

    .line 989
    :cond_6
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    .line 990
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 991
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: NEW_USER"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->isHUI6014Err()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 993
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: SOC removal"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 994
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onCloudSyncWorkingStopped()V

    .line 995
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveNewUserOptInCase(I)V

    .line 996
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->NewUserOptIn_PrmptMsg1:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    goto :goto_1

    .line 999
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_GET_TC:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    goto :goto_1

    .line 1002
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: TBS_TC"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->REQ_HUI_TOKEN:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 1036
    :cond_9
    :goto_1
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/cloudrequest/RequestHUIToken;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->getApiName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1037
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v2, "handlerUIonSuccessProvisionAPI: RequestHUIToken API success"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    if-nez v0, :cond_a

    .line 1040
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 1043
    :cond_a
    return-void
.end method

.method private initPrefenceValues()V
    .locals 1

    .line 105
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNewUserOptInCase()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNewUserOptInCase:I

    .line 106
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->ifSteadyState()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    .line 107
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->hasUserOptedIn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    .line 108
    nop

    .line 109
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getLastScreen()I

    move-result v0

    .line 108
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->valueOf(I)Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 110
    nop

    .line 111
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getLastScreenUserStopBackup()I

    move-result v0

    .line 110
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->valueOf(I)Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 112
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->hasUserDeleteAccount()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    .line 113
    return-void
.end method

.method private initSharedPreference()V
    .locals 3

    .line 1303
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 1304
    .local v0, "preference":Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelResURL(Ljava/lang/String;)V

    .line 1305
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelURL(Ljava/lang/String;)V

    .line 1306
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMACallBackURL(Ljava/lang/String;)V

    .line 1307
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelCreateTime(J)V

    .line 1308
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveOMAChannelLifeTime(J)V

    .line 1309
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->clearOMASubscriptionChannelDuration()V

    .line 1310
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->clearOMASubscriptionTime()V

    .line 1311
    return-void
.end method

.method private static isBase64(Ljava/lang/String;)Z
    .locals 2
    .param p0, "str"    # Ljava/lang/String;

    .line 121
    const-string v0, "^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{3}=|[A-Za-z0-9+/]{2}==)?$"

    .line 122
    .local v0, "base64Pattern":Ljava/lang/String;
    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method

.method private logCurrentWorkingStatus()V
    .locals 3

    .line 1149
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "logCurrentWorkingStatus: [mLastSavedMessageIdAfterStop: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPaused: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mNewUserOptInCase: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNewUserOptInCase:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mIfSteadyState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mHasUserOptedIn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mLastUIScreen: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " mLastScreenUserStopBackup: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " mHasUserDeleteAccount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    return-void
.end method

.method private notifyMsgAppNonPopup(II)V
    .locals 4
    .param p1, "screen"    # I
    .param p2, "nextScreen"    # I

    .line 1095
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "screen to display: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWithTerms_PrmptMsg3:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->ExistingUserOptInWoTerms_PrmpMsg4:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1097
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1098
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 1099
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreenUserStopBackup(I)V

    .line 1101
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 1102
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg9:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    const/4 v2, 0x0

    const-string v3, "non_pop_up"

    invoke-interface {v0, v1, v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 1104
    if-lez p2, :cond_2

    .line 1105
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    invoke-interface {v0, p1, v3, p2}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    goto :goto_0

    .line 1107
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    invoke-interface {v0, p1, v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 1109
    :goto_0
    return-void
.end method

.method private onProvisionAPIFail(Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    .line 1072
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProvisionAPIFail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->handlerUIonFailedProvisionAPI(Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;)V

    .line 1075
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;->mErrorCode:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1076
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;->mRequest:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;->mErrorCode:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    goto :goto_0

    .line 1078
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;->mRequest:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-static {p0, v0}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorCode(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 1080
    :goto_0
    return-void
.end method

.method private onProvisionAPISuccess(Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;

    .line 968
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProvisionAPISuccess: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->handlerUIonSuccessProvisionAPI(Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;)V

    .line 971
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 972
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mRequest:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mCallFlow:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->callHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    goto :goto_0

    .line 974
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;->mRequest:Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    invoke-static {p0, v0}, Lcom/sec/internal/ims/cmstore/callHandling/successfullCall/SuccessfulCallHandling;->callHandling(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V

    .line 976
    :goto_0
    return-void
.end method

.method private onProvisionReady()V
    .locals 2

    .line 960
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "onProvisionReady"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveIfSteadyState(Z)V

    .line 962
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyState_PrmptMsg5:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 963
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onProvisionSuccess()V

    .line 964
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->unregisterDataSmsReceiver()V

    .line 965
    return-void
.end method

.method private readNcHost()Z
    .locals 7

    .line 126
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "readNcHost()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    const/4 v0, 0x0

    .line 128
    .local v0, "isChanged":Z
    new-instance v1, Lcom/sec/ims/settings/RcsConfigurationReader;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/sec/ims/settings/RcsConfigurationReader;-><init>(Landroid/content/Context;)V

    .line 129
    .local v1, "rcsConfigurationReader":Lcom/sec/ims/settings/RcsConfigurationReader;
    const-string/jumbo v2, "root/application/1/serviceproviderext/nc_url"

    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/RcsConfigurationReader;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 130
    .local v2, "nc":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "nc="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 132
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 133
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->isBase64(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 135
    :try_start_0
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    .line 138
    goto :goto_0

    .line 136
    :catch_0
    move-exception v3

    .line 137
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v5, "Failed to decrypt the NC"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :cond_0
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNcHost()Ljava/lang/String;

    move-result-object v3

    .line 141
    .local v3, "oldNc":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "oldnc="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 143
    const/4 v0, 0x1

    .line 144
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "save nc= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveNcHost(Ljava/lang/String;)V

    .line 148
    .end local v3    # "oldNc":Ljava/lang/String;
    :cond_1
    return v0
.end method

.method private readNcNmsHost()V
    .locals 0

    .line 116
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->readNcHost()Z

    .line 117
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->readNmsHost()Z

    .line 118
    return-void
.end method

.method private readNmsHost()Z
    .locals 7

    .line 152
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "readNmsHost()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    new-instance v0, Lcom/sec/ims/settings/RcsConfigurationReader;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/ims/settings/RcsConfigurationReader;-><init>(Landroid/content/Context;)V

    .line 154
    .local v0, "rcsConfigurationReader":Lcom/sec/ims/settings/RcsConfigurationReader;
    const-string/jumbo v1, "root/application/1/serviceproviderext/nms_url"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/RcsConfigurationReader;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 155
    .local v1, "nms":Ljava/lang/String;
    const/4 v2, 0x0

    .line 156
    .local v2, "isChanged":Z
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "nms="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 159
    :try_start_0
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v1, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    .line 162
    goto :goto_0

    .line 160
    :catch_0
    move-exception v3

    .line 161
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v5, "Failed to decrypt the NMS"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "save acs nms= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveAcsNmsHost(Ljava/lang/String;)V

    .line 166
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getNmsHost()Ljava/lang/String;

    move-result-object v3

    .line 167
    .local v3, "oldNms":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "oldNms="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 169
    const/4 v2, 0x1

    .line 173
    .end local v3    # "oldNms":Ljava/lang/String;
    :cond_0
    return v2
.end method

.method private registerConfigurationObserver()V
    .locals 4

    .line 177
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/settings/RcsConfigurationReader;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    new-instance v2, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController$1;

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    invoke-direct {v2, p0, v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController$1;-><init>(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;Landroid/os/Handler;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 201
    return-void
.end method

.method private registerDataSmsReceiver()V
    .locals 3

    .line 236
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerDataSmsReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.DATA_SMS_RECEIVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 239
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "*"

    const-string v2, "5586"

    invoke-virtual {v0, v1, v2}, Landroid/content/IntentFilter;->addDataAuthority(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    const-string/jumbo v1, "sms"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 241
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    if-nez v1, :cond_0

    .line 242
    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    .line 243
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 245
    :cond_0
    return-void
.end method

.method private registerNetworkChangeReceiver()V
    .locals 3

    .line 204
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerNetworkChangeReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNetworkChangeReceiver:Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;

    if-nez v0, :cond_0

    .line 206
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 207
    .local v0, "localIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 208
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 209
    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 210
    new-instance v1, Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;)V

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNetworkChangeReceiver:Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;

    .line 211
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNetworkChangeReceiver:Lcom/sec/internal/ims/cmstore/receiver/NetworkChangeReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 213
    .end local v0    # "localIntentFilter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method private registerSmsReceiver()V
    .locals 3

    .line 216
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.provider.Telephony.SMS_RECEIVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 218
    .local v0, "localIntentFilter":Landroid/content/IntentFilter;
    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 219
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    if-nez v1, :cond_0

    .line 220
    new-instance v1, Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;)V

    iput-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    .line 221
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 223
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "registerSmsReceiver"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-void
.end method

.method private saveIfSteadyState(Z)V
    .locals 1
    .param p1, "steadystate"    # Z

    .line 1129
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveIfSteadyState(Z)V

    .line 1130
    iput-boolean p1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIfSteadyState:Z

    .line 1131
    return-void
.end method

.method private saveLastScreen(I)V
    .locals 1
    .param p1, "screen"    # I

    .line 1134
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveLastScreen(I)V

    .line 1135
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->valueOf(I)Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1136
    return-void
.end method

.method private saveLastScreenUserStopBackup(I)V
    .locals 1
    .param p1, "screenId"    # I

    .line 1139
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveLastScreenUserStopBackup(I)V

    .line 1140
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->valueOf(I)Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastScreenUserStopBackup:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    .line 1141
    return-void
.end method

.method private saveNewUserOptInCase(I)V
    .locals 1
    .param p1, "optinCase"    # I

    .line 1119
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveNewUserOptInCase(I)V

    .line 1120
    iput p1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mNewUserOptInCase:I

    .line 1121
    return-void
.end method

.method private saveUserDeleteAccount(Z)V
    .locals 1
    .param p1, "hasUserDeleteAccout"    # Z

    .line 1144
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserDeleteAccount(Z)V

    .line 1145
    iput-boolean p1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserDeleteAccount:Z

    .line 1146
    return-void
.end method

.method private saveUserOptedIn(Z)V
    .locals 1
    .param p1, "ifoptin"    # Z

    .line 1124
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveUserOptedIn(Z)V

    .line 1125
    iput-boolean p1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mHasUserOptedIn:Z

    .line 1126
    return-void
.end method

.method private startOOBE()V
    .locals 4

    .line 948
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg10:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    const-string v2, "non_pop_up"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 951
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object v0

    check-cast v0, Ljava/net/CookieManager;

    invoke-virtual {v0}, Ljava/net/CookieManager;->getCookieStore()Ljava/net/CookieStore;

    move-result-object v0

    invoke-interface {v0}, Ljava/net/CookieStore;->removeAll()Z

    .line 952
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->clearAll()V

    .line 953
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onCleanBufferDbRequired()V

    .line 954
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->initPrefenceValues()V

    .line 956
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_PHONE_ACCOUNT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->update(I)Z

    .line 957
    return-void
.end method

.method private startPhoneStateListener()V
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mAmbsPhoneStateListener:Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;->startListen()V

    .line 257
    return-void
.end method

.method private stopPhoneStateListener()V
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mAmbsPhoneStateListener:Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/AmbsPhoneStateListener;->stopListen()V

    .line 261
    return-void
.end method

.method private stopProvisioningAPIs()V
    .locals 2

    .line 1112
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopProvisioningAPIs"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    .line 1114
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->removeMessages(I)V

    .line 1113
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1116
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private unregisterDataSmsReceiver()V
    .locals 2

    .line 248
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterDataSmsReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    if-eqz v0, :cond_0

    .line 250
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 251
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mDataSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/DataSMSReceiver;

    .line 253
    :cond_0
    return-void
.end method

.method private unregisterSmsReceiver()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    if-eqz v0, :cond_0

    .line 228
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 229
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mSmsReceiver:Lcom/sec/internal/ims/cmstore/ambs/receiver/SmsReceiver;

    .line 231
    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 273
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 274
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-direct {p0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->logCurrentWorkingStatus()V

    .line 278
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 310
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v3, "EVENT_STOP"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    iput-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    .line 312
    iput v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 313
    goto/16 :goto_0

    .line 332
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "EVENT_PAUSE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    iput-boolean v2, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    .line 334
    goto/16 :goto_0

    .line 315
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v3, "EVENT_RESUME"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    iget-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    if-eqz v0, :cond_1

    .line 319
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mPaused:Z

    .line 320
    iget v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    if-eq v0, v1, :cond_0

    .line 321
    nop

    .line 322
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 323
    .local v0, "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 324
    iput v1, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mLastSavedMessageIdAfterStop:I

    .line 325
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "resume successfully"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    .end local v0    # "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    goto :goto_0

    .line 327
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "no saved event"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 302
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "EVENT_PROVISIONAPI_FAIL"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    .line 304
    .local v0, "failParam":Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;
    if-eqz v0, :cond_1

    .line 305
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onProvisionAPIFail(Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;)V

    goto :goto_0

    .line 294
    .end local v0    # "failParam":Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "EVENT_PROVISIONAPI_SUCCESS"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;

    .line 297
    .local v0, "successParam":Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;
    if-eqz v0, :cond_1

    .line 298
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->onProvisionAPISuccess(Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;)V

    goto :goto_0

    .line 287
    .end local v0    # "successParam":Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "EVENT_UI_ACTIONS"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/UIEventParam;

    .line 289
    .local v0, "uieventParam":Lcom/sec/internal/ims/cmstore/params/UIEventParam;
    if-eqz v0, :cond_1

    .line 290
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/UIEventParam;->mUIScreen:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/params/UIEventParam;->mMessage:Ljava/lang/String;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->handleUIEvent(Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;Ljava/lang/String;)V

    goto :goto_0

    .line 280
    .end local v0    # "uieventParam":Lcom/sec/internal/ims/cmstore/params/UIEventParam;
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "EVENT_PROVISION_API"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    .line 282
    .local v0, "type":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    if-eqz v0, :cond_1

    .line 283
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->handleProvisionEvent(Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;)V

    .line 338
    .end local v0    # "type":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    :cond_1
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 1204
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    .line 1205
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;
    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1206
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "newParam"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 1198
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    .line 1199
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;
    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1200
    return-void
.end method

.method public onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;

    .line 1192
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    .line 1193
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/FailedAPICallResponseParam;
    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1194
    return-void
.end method

.method public onFailedEvent(ILjava/lang/Object;)V
    .locals 0
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 1226
    return-void
.end method

.method public onFixedFlow(I)V
    .locals 4
    .param p1, "event"    # I

    .line 1215
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 1216
    .local v0, "eventType":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFixedFlow: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1218
    return-void
.end method

.method public onFixedFlowWithMessage(Landroid/os/Message;)V
    .locals 0
    .param p1, "msg"    # Landroid/os/Message;

    .line 1232
    return-void
.end method

.method public onGoToEvent(ILjava/lang/Object;)V
    .locals 4
    .param p1, "event"    # I
    .param p2, "param"    # Ljava/lang/Object;

    .line 1161
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 1162
    .local v0, "eventType":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onGoToEvent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1163
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1164
    return-void
.end method

.method public onMailBoxMigrationReset()V
    .locals 2

    .line 1314
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string v1, "onMailBoxMigrationReset."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mIWorkingStatusProvisionListener:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;->onMailBoxMigrationReset()V

    .line 1316
    return-void
.end method

.method public onMoveOnToNext(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "param"    # Ljava/lang/Object;

    .line 1168
    return-void
.end method

.method public onOmaFailExceedMaxCount()V
    .locals 4

    .line 1289
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    const/4 v2, 0x0

    const-string/jumbo v3, "pop_up"

    invoke-interface {v0, v1, v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 1291
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->showInitsyncIndicator(Z)V

    .line 1292
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->notifyMsgAppNonPopup(II)V

    .line 1293
    sget-object v0, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->SteadyStateError_ErrMsg7:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->saveLastScreen(I)V

    .line 1294
    return-void
.end method

.method public onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "errorCode"    # Ljava/lang/String;
    .param p3, "retryAfter"    # I

    .line 1210
    invoke-static {p0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/callHandling/errorHandling/ErrorRuleHandling;->handleErrorHeader(Lcom/sec/internal/ims/cmstore/interfaces/IControllerCommonInterface;Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V

    .line 1211
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;

    .line 1179
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    .line 1180
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1181
    return-void
.end method

.method public onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "callFlow"    # Ljava/lang/String;

    .line 1172
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V

    .line 1174
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/SuccessfullAPICallResponseParam;
    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1175
    return-void
.end method

.method public onSuccessfulEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;ILjava/lang/Object;)V
    .locals 0
    .param p1, "request"    # Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;
    .param p2, "event"    # I
    .param p3, "param"    # Ljava/lang/Object;

    .line 1188
    return-void
.end method

.method public onUIButtonProceed(ILjava/lang/String;)Z
    .locals 3
    .param p1, "screenName"    # I
    .param p2, "message"    # Ljava/lang/String;

    .line 265
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/UIEventParam;

    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->valueOf(I)Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Lcom/sec/internal/ims/cmstore/params/UIEventParam;-><init>(Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;Ljava/lang/String;)V

    .line 267
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/UIEventParam;
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 268
    const/4 v1, 0x1

    return v1
.end method

.method public pause()V
    .locals 2

    .line 1249
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "pause"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1251
    return-void
.end method

.method public resume()V
    .locals 2

    .line 1244
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "resume"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1245
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1246
    return-void
.end method

.method public setOnApiSucceedOnceListener(Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/cmstore/omanetapi/OMANetAPIHandler$OnApiSucceedOnceListener;

    .line 1299
    return-void
.end method

.method public start()V
    .locals 3

    .line 1235
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1238
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->CHK_INITIAL_STATE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->getId()I

    move-result v0

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->updateDelay(IJ)Z

    .line 1239
    return-void
.end method

.method public stop()V
    .locals 1

    .line 1254
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    .line 1255
    return-void
.end method

.method public update(I)Z
    .locals 4
    .param p1, "eventType"    # I

    .line 1259
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 1260
    .local v0, "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessage(Landroid/os/Message;)Z

    move-result v1

    return v1
.end method

.method public updateDelay(IJ)Z
    .locals 4
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 1266
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 1267
    .local v0, "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " delayed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1269
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result v1

    return v1
.end method

.method public updateDelayRetry(IJ)Z
    .locals 4
    .param p1, "eventType"    # I
    .param p2, "delay"    # J

    .line 1274
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->mUIInterface:Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;

    sget-object v1, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->Settings_PrmptMsg11:Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$AttAmbsUIScreenNames;->getId()I

    move-result v1

    const-string v2, "non_pop_up"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;->notifyUIScreen(ILjava/lang/String;I)V

    .line 1276
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;

    move-result-object v0

    .line 1277
    .local v0, "event":Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$ProvisionEventType;
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " delayed retry "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1279
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1, p2, p3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionController;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result v1

    return v1
.end method

.method public updateMessage(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 1285
    const/4 v0, 0x0

    return v0
.end method
