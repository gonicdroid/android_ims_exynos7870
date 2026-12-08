.class public abstract Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
.super Landroid/os/Handler;
.source "NSDSModuleBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase$InitialState;
    }
.end annotation


# instance fields
.field mState:Lcom/sec/internal/ims/util/State;


# direct methods
.method protected constructor <init>(Landroid/os/Looper;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;

    .line 21
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 18
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase$InitialState;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase$InitialState;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->mState:Lcom/sec/internal/ims/util/State;

    .line 22
    return-void
.end method


# virtual methods
.method public activateAllVirtualLines()V
    .locals 0

    .line 94
    return-void
.end method

.method public activateLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;)V
    .locals 0
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "lineDetail"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 88
    return-void
.end method

.method public activateSimDevice(II)V
    .locals 0
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 85
    return-void
.end method

.method public addHuntGroupWithSmsCode(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "smsCode"    # Ljava/lang/String;

    .line 69
    return-void
.end method

.method public authorizeMsisdn(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 124
    return-void
.end method

.method public cancelMsisdnAuthorization(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 121
    return-void
.end method

.method public confirmPushMsgDelivery(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .line 54
    return-void
.end method

.method public createDummyAccount(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 118
    return-void
.end method

.method public createValidTmoAccount(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V
    .locals 0
    .param p1, "profile"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    .line 138
    return-void
.end method

.method public deactivateAllVirtualLines()V
    .locals 0

    .line 97
    return-void
.end method

.method public deactivateLine(JLjava/lang/String;)V
    .locals 0
    .param p1, "lineId"    # J
    .param p3, "msisdn"    # Ljava/lang/String;

    .line 91
    return-void
.end method

.method public deactivateSimDevice(Z)V
    .locals 0
    .param p1, "forcedDueToAuthFailure"    # Z

    .line 106
    return-void
.end method

.method public dump()V
    .locals 0

    .line 153
    return-void
.end method

.method public getTRN(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;)V
    .locals 0
    .param p1, "fromMsisdn"    # Ljava/lang/String;
    .param p3, "trnReceivedListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;",
            ")V"
        }
    .end annotation

    .line 147
    .local p2, "toMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method

.method public handleVoWifToggleOffEvent()V
    .locals 0

    .line 115
    return-void
.end method

.method public handleVoWifToggleOnEvent()V
    .locals 0

    .line 112
    return-void
.end method

.method public initForDeviceReady()V
    .locals 0

    .line 31
    return-void
.end method

.method public onDeviceReady()V
    .locals 0

    .line 34
    return-void
.end method

.method public onSimNotAvailable()V
    .locals 0

    .line 28
    return-void
.end method

.method public onSimReady(Z)V
    .locals 0
    .param p1, "isSwapped"    # Z

    .line 25
    return-void
.end method

.method public openCreateAccountPage()V
    .locals 0

    .line 103
    return-void
.end method

.method public openLoginPage()V
    .locals 0

    .line 100
    return-void
.end method

.method public queueAccessSteeringUpdate()V
    .locals 0

    .line 141
    return-void
.end method

.method public queueAccountLogin()V
    .locals 0

    .line 57
    return-void
.end method

.method public queueAccountLogout(IZ)V
    .locals 0
    .param p1, "reasonCode"    # I
    .param p2, "forcedDueToAuthFailure"    # Z

    .line 63
    return-void
.end method

.method public queueGcmTokenRetrieval()V
    .locals 0

    .line 45
    return-void
.end method

.method public queuePushTokenUpdateInEntitlementServer()V
    .locals 0

    .line 48
    return-void
.end method

.method public queueRefreshDeviceAndServiceInfo(II)V
    .locals 0
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 72
    return-void
.end method

.method public queueRefreshDeviceConfig(I)V
    .locals 0
    .param p1, "retyCount"    # I

    .line 42
    return-void
.end method

.method public queueRemoveLineSubscription(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 51
    return-void
.end method

.method public registerEventMessenger(Landroid/os/Messenger;)V
    .locals 0
    .param p1, "messenger"    # Landroid/os/Messenger;

    .line 60
    return-void
.end method

.method public requestNewSITFromEntitlement(Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 135
    return-void
.end method

.method public retrieveAkaToken(II)V
    .locals 0
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 150
    return-void
.end method

.method public unregisterEventMessenger(Landroid/os/Messenger;)V
    .locals 0
    .param p1, "messenger"    # Landroid/os/Messenger;

    .line 66
    return-void
.end method

.method public updateDeviceNameInDb(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceUId"    # Ljava/lang/String;
    .param p2, "deviceName"    # Ljava/lang/String;

    .line 75
    return-void
.end method

.method public updateDeviceNameInEntitlement(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;)V
    .locals 0
    .param p1, "deviceId"    # J
    .param p3, "deviceName"    # Ljava/lang/String;
    .param p4, "deviceNameUpdateListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;

    .line 132
    return-void
.end method

.method public updateE911Address()V
    .locals 0

    .line 109
    return-void
.end method

.method public updateEntitlementUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .line 144
    return-void
.end method

.method public updateLineNameInDb(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "friendlyName"    # Ljava/lang/String;

    .line 78
    return-void
.end method

.method public updateLineNameInEntitlement(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V
    .locals 0
    .param p1, "lineId"    # J
    .param p3, "lineName"    # Ljava/lang/String;
    .param p4, "lineNameUpdateListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    .line 128
    return-void
.end method

.method public updatePendingLineStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "granteeMsisdn"    # Ljava/lang/String;
    .param p3, "grantStatus"    # Ljava/lang/String;

    .line 82
    return-void
.end method
