.class public Lcom/google/ims/GoogleImsService$ImsNotifier;
.super Ljava/lang/Object;
.source "GoogleImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/GoogleImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ImsNotifier"
.end annotation


# instance fields
.field private final mRegistrationCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/telephony/ims/aidl/IImsRegistrationCallback;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/google/ims/GoogleImsService;


# direct methods
.method public constructor <init>(Lcom/google/ims/GoogleImsService;)V
    .locals 1
    .param p1, "this$0"    # Lcom/google/ims/GoogleImsService;

    .line 1349
    iput-object p1, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1347
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    .line 1350
    return-void
.end method

.method private notifyRegistrationCallback(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V
    .locals 9
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "registered"    # Z
    .param p3, "error"    # Lcom/sec/ims/ImsRegistrationError;

    .line 1403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyCallback: phoneid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1404
    iget-object v0, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1405
    .local v0, "registrationCallback":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/telephony/ims/aidl/IImsRegistrationCallback;>;"
    const/4 v2, 0x0

    .line 1406
    .local v2, "callback":Landroid/telephony/ims/aidl/IImsRegistrationCallback;
    if-eqz v0, :cond_3

    .line 1407
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 1408
    .local v3, "callbackSize":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyCallback: set size "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1410
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v3, :cond_2

    .line 1412
    :try_start_0
    invoke-virtual {v0, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    move-object v2, v5

    .line 1414
    if-eqz v2, :cond_1

    .line 1415
    if-eqz p2, :cond_0

    .line 1416
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v5

    invoke-static {v5}, Lcom/google/ims/GoogleImsService;->getRegistrationTech(I)I

    move-result v5

    invoke-interface {v2, v5}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onRegistered(I)V

    .line 1417
    iget-object v5, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v6

    invoke-static {v5, v6, p1}, Lcom/google/ims/GoogleImsService;->access$100(Lcom/google/ims/GoogleImsService;ILcom/sec/ims/ImsRegistration;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1418
    iget-object v5, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v5}, Lcom/google/ims/GoogleImsService;->access$200(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;

    move-result-object v5

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/net/Uri;

    invoke-interface {v2, v5}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onSubscriberAssociatedUriChanged([Landroid/net/Uri;)V

    goto :goto_1

    .line 1421
    :cond_0
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistrationError;->getSipErrorCode()I

    move-result v6

    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistrationError;->getDeregistrationReason()I

    move-result v7

    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistrationError;->getSipErrorReason()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1422
    .local v5, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    invoke-interface {v2, v5}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onDeregistered(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1423
    const/4 v6, 0x0

    new-array v6, v6, [Landroid/net/Uri;

    invoke-interface {v2, v6}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onSubscriberAssociatedUriChanged([Landroid/net/Uri;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1429
    .end local v5    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_1
    :goto_1
    goto :goto_2

    .line 1426
    :catch_0
    move-exception v5

    .line 1427
    .local v5, "e":Landroid/os/RemoteException;
    const-string v6, "notifyCallback failed"

    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1428
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1410
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1432
    .end local v4    # "i":I
    :cond_2
    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1433
    .end local v3    # "callbackSize":I
    goto :goto_3

    .line 1434
    :cond_3
    const-string v3, "notifyCallback: no callback"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    :goto_3
    return-void
.end method

.method private notifyRegistrationListener(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V
    .locals 8
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "registered"    # Z
    .param p3, "error"    # Lcom/sec/ims/ImsRegistrationError;

    .line 1439
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 1440
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyListener: phoneid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GoogleImsService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyListener: mServiceList size "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1442
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1443
    .local v3, "key":Ljava/lang/Integer;
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/ims/internal/ServiceProfile;

    .line 1444
    .local v4, "service":Lcom/google/ims/internal/ServiceProfile;
    nop

    .line 1445
    invoke-virtual {v4}, Lcom/google/ims/internal/ServiceProfile;->getRegistrationListener()Lcom/android/ims/internal/IImsRegistrationListener;

    move-result-object v5

    .line 1446
    .local v5, "listener":Lcom/android/ims/internal/IImsRegistrationListener;
    invoke-virtual {v4}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v6

    if-eq v0, v6, :cond_0

    .line 1447
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Not regi on Slot "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1448
    goto :goto_0

    .line 1452
    :cond_0
    if-eqz p2, :cond_1

    .line 1453
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v6

    invoke-static {v6}, Lcom/google/ims/GoogleImsService;->getRegistrationTech(I)I

    move-result v6

    invoke-interface {v5, v6}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationConnectedWithRadioTech(I)V

    .line 1455
    iget-object v6, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v6, v0, p1}, Lcom/google/ims/GoogleImsService;->access$100(Lcom/google/ims/GoogleImsService;ILcom/sec/ims/ImsRegistration;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1456
    iget-object v6, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v6}, Lcom/google/ims/GoogleImsService;->access$200(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/net/Uri;

    invoke-interface {v5, v6}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V

    goto :goto_1

    .line 1459
    :cond_1
    nop

    .line 1460
    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistrationError;->getSipErrorCode()I

    move-result v6

    invoke-static {v6}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleImsReason(I)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v6

    .line 1461
    .local v6, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    invoke-interface {v5, v6}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1462
    const/4 v7, 0x0

    new-array v7, v7, [Landroid/net/Uri;

    invoke-interface {v5, v7}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1467
    .end local v6    # "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_2
    :goto_1
    goto :goto_2

    .line 1464
    :catch_0
    move-exception v6

    .line 1465
    .local v6, "e":Landroid/os/RemoteException;
    const-string v7, "notifyListener failed"

    invoke-static {v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1466
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1468
    .end local v3    # "key":Ljava/lang/Integer;
    .end local v4    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v5    # "listener":Lcom/android/ims/internal/IImsRegistrationListener;
    .end local v6    # "e":Landroid/os/RemoteException;
    :goto_2
    goto :goto_0

    .line 1469
    :cond_3
    return-void
.end method


# virtual methods
.method public addCallback(ILandroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 1354
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1355
    .local v0, "registrationList":[Lcom/sec/ims/ImsRegistration;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty([Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1356
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 1357
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    if-ne v4, p1, :cond_1

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1358
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "addCallback notify already registered phoneId:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "GoogleImsService"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1360
    :try_start_0
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v4

    invoke-static {v4}, Lcom/google/ims/GoogleImsService;->getRegistrationTech(I)I

    move-result v4

    invoke-interface {p2, v4}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onRegistered(I)V

    .line 1362
    iget-object v4, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v4, p1, v3}, Lcom/google/ims/GoogleImsService;->access$100(Lcom/google/ims/GoogleImsService;ILcom/sec/ims/ImsRegistration;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1363
    iget-object v4, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v4}, Lcom/google/ims/GoogleImsService;->access$200(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/net/Uri;

    invoke-interface {p2, v4}, Landroid/telephony/ims/aidl/IImsRegistrationCallback;->onSubscriberAssociatedUriChanged([Landroid/net/Uri;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1368
    :cond_0
    goto :goto_1

    .line 1365
    :catch_0
    move-exception v4

    .line 1366
    .local v4, "e":Landroid/os/RemoteException;
    const-string v6, "notifyCallback failed"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1356
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "e":Landroid/os/RemoteException;
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1373
    :cond_2
    iget-object v1, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1374
    iget-object v1, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Landroid/os/RemoteCallbackList;

    invoke-direct {v3}, Landroid/os/RemoteCallbackList;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1377
    :cond_3
    iget-object v1, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 1379
    return-void
.end method

.method public notifyFeatureCapableChanged(I)V
    .locals 8
    .param p1, "phoneId"    # I

    .line 1567
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1568
    .local v1, "key":Ljava/lang/Integer;
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/internal/ServiceProfile;

    .line 1569
    .local v2, "service":Lcom/google/ims/internal/ServiceProfile;
    const-string v3, "GoogleImsService"

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v4

    if-eq p1, v4, :cond_0

    goto :goto_2

    .line 1574
    :cond_0
    invoke-virtual {v2}, Lcom/google/ims/internal/ServiceProfile;->getRegistrationListener()Lcom/android/ims/internal/IImsRegistrationListener;

    move-result-object v4

    .line 1576
    .local v4, "listener":Lcom/android/ims/internal/IImsRegistrationListener;
    :try_start_0
    invoke-virtual {v2}, Lcom/google/ims/internal/ServiceProfile;->getServiceClass()I

    move-result v5

    iget-object v6, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    iget-object v7, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v7}, Lcom/google/ims/GoogleImsService;->access$800(Lcom/google/ims/GoogleImsService;)[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    move-result-object v7

    aget-object v7, v7, p1

    invoke-static {v6, v7}, Lcom/google/ims/GoogleImsService;->access$900(Lcom/google/ims/GoogleImsService;Landroid/telephony/ims/feature/ImsFeature$Capabilities;)[I

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v4, v5, v6, v7}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationFeatureCapabilityChanged(I[I[I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1580
    goto :goto_1

    .line 1577
    :catch_0
    move-exception v5

    .line 1578
    .local v5, "e":Landroid/os/RemoteException;
    const-string v6, "notifyListener failed"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    invoke-virtual {v5}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1581
    .end local v1    # "key":Ljava/lang/Integer;
    .end local v2    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v4    # "listener":Lcom/android/ims/internal/IImsRegistrationListener;
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_1
    goto :goto_0

    .line 1570
    .restart local v1    # "key":Ljava/lang/Integer;
    .restart local v2    # "service":Lcom/google/ims/internal/ServiceProfile;
    :cond_1
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not regi on Slot "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1571
    goto :goto_0

    .line 1582
    .end local v1    # "key":Ljava/lang/Integer;
    .end local v2    # "service":Lcom/google/ims/internal/ServiceProfile;
    :cond_2
    return-void
.end method

.method public notifyImsRegistration(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V
    .locals 2
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "registered"    # Z
    .param p3, "error"    # Lcom/sec/ims/ImsRegistrationError;

    .line 1394
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1395
    invoke-direct {p0, p1, p2, p3}, Lcom/google/ims/GoogleImsService$ImsNotifier;->notifyRegistrationCallback(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V

    .line 1396
    invoke-direct {p0, p1, p2, p3}, Lcom/google/ims/GoogleImsService$ImsNotifier;->notifyRegistrationListener(Lcom/sec/ims/ImsRegistration;ZLcom/sec/ims/ImsRegistrationError;)V

    goto :goto_0

    .line 1398
    :cond_0
    const-string v0, "GoogleImsService"

    const-string v1, "do not notify in case of Emergency or RCS only registration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1400
    :goto_0
    return-void
.end method

.method public onCdpnInfo(ILjava/lang/String;I)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "calledPartyNumber"    # Ljava/lang/String;
    .param p3, "timeout"    # I

    .line 1534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "calledPartyNumber: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1536
    const-string v0, ""

    .line 1537
    .local v0, "number":Ljava/lang/String;
    const-string v2, " "

    const-string v3, "[^+?0-9]+"

    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1538
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    .line 1539
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "number: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1541
    :try_start_0
    iget-object v1, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v1}, Lcom/google/ims/GoogleImsService;->access$500(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ims/internal/ISecImsMmTelEventListener;

    invoke-interface {v1, p2, p3}, Lcom/android/ims/internal/ISecImsMmTelEventListener;->onCdpnInfo(Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1544
    goto :goto_0

    .line 1542
    :catch_0
    move-exception v1

    .line 1543
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1545
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public onDialogEvent(Lcom/sec/ims/DialogEvent;)V
    .locals 5
    .param p1, "de"    # Lcom/sec/ims/DialogEvent;

    .line 1548
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDialogEventwith phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$600()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1551
    iget-object v0, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getRegId()I

    move-result v2

    invoke-static {v0, v2}, Lcom/google/ims/GoogleImsService;->access$700(Lcom/google/ims/GoogleImsService;I)I

    move-result v0

    .line 1552
    .local v0, "deMdecType":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDialogEventwith deMdecType : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1553
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$600()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsMultiEndPointImpl;

    invoke-virtual {v2, p1, v0}, Lcom/google/ims/ImsMultiEndPointImpl;->setDialogInfo(Lcom/sec/ims/DialogEvent;I)V

    .line 1556
    :try_start_0
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$600()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/ims/ImsMultiEndPointImpl;

    invoke-virtual {v2}, Lcom/google/ims/ImsMultiEndPointImpl;->getImsExternalCallStateListener()Lcom/android/ims/internal/IImsExternalCallStateListener;

    move-result-object v2

    .line 1557
    .local v2, "listener":Lcom/android/ims/internal/IImsExternalCallStateListener;
    nop

    .line 1558
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$600()Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/ims/DialogEvent;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/ims/ImsMultiEndPointImpl;

    invoke-virtual {v3}, Lcom/google/ims/ImsMultiEndPointImpl;->getExternalCallStateList()Ljava/util/List;

    move-result-object v3

    .line 1557
    invoke-interface {v2, v3}, Lcom/android/ims/internal/IImsExternalCallStateListener;->onImsExternalCallStateUpdate(Ljava/util/List;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1562
    .end local v2    # "listener":Lcom/android/ims/internal/IImsExternalCallStateListener;
    goto :goto_0

    .line 1559
    :catch_0
    move-exception v2

    .line 1560
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "notifyListener failed"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1564
    .end local v0    # "deMdecType":I
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    return-void
.end method

.method public onIncomingCall(II)V
    .locals 13
    .param p1, "phoneId"    # I
    .param p2, "callId"    # I

    .line 1472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onIncomingCall: callId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1473
    const/4 v0, 0x0

    const-string v2, "net.sip.vzthirdpartyapi"

    invoke-static {v2, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1474
    const-string v0, "onIncomingCall, thirdparty mode enabled, ignore event"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    return-void

    .line 1478
    :cond_0
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1479
    .local v3, "key":Ljava/lang/Integer;
    invoke-static {}, Lcom/google/ims/GoogleImsService;->access$300()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/ims/internal/ServiceProfile;

    .line 1480
    .local v4, "service":Lcom/google/ims/internal/ServiceProfile;
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v5

    if-ne v5, p1, :cond_6

    .line 1481
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    .line 1482
    .local v5, "fillIn":Landroid/content/Intent;
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "android:imsCallID"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1483
    const-string v6, "android:imsServiceId"

    invoke-virtual {v5, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1486
    :try_start_0
    iget-object v6, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v6}, Lcom/google/ims/GoogleImsService;->access$400(Lcom/google/ims/GoogleImsService;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v6

    invoke-virtual {v6, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v6

    .line 1487
    .local v6, "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    if-eqz v6, :cond_5

    .line 1488
    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v7

    .line 1489
    .local v7, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 1490
    const-string v8, "com.samsung.telephony.extra.SEM_EXTRA_FORWARDED_CALL"

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1493
    :cond_1
    iget-object v8, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v8}, Lcom/google/ims/GoogleImsService;->access$400(Lcom/google/ims/GoogleImsService;)Lcom/sec/internal/ims/volte2/VolteServiceModule;

    move-result-object v8

    invoke-virtual {v8, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isMdecRegExist(I)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1494
    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v8

    .line 1495
    .local v8, "mdecType":I
    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v9

    .line 1497
    .local v9, "sessionId":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onIncomingCall: mdecType:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " sessionId:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1498
    const-string v10, "com.samsung.telephony.extra.CMC_TYPE"

    invoke-virtual {v5, v10, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1499
    const-string v10, "com.samsung.telephony.extra.CMC_SESSION_ID"

    invoke-virtual {v5, v10, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1500
    const/4 v10, 0x1

    if-ne v8, v10, :cond_5

    .line 1501
    const-string v10, "com.samsung.telephony.extra.CMC_DIAL_TO"

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1502
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 1503
    const-string v10, "com.samsung.telephony.extra.CMC_REPLACE_CALL_ID"

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1505
    const-string v10, "com.samsung.telephony.extra.CMC_DEVICE_ID_BY_SD"

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1506
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SEM_EXTRA_CMC_DEVICE_ID_BY_SD = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1507
    :cond_2
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 1508
    const-string v10, "com.samsung.telephony.extra.CMC_DEVICE_ID"

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1509
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "CMC_DEVICE_ID = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    :cond_3
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getMdecLineSlotIndex()I

    move-result v10

    .line 1513
    .local v10, "mdecLineSlotIndex":I
    const/4 v11, -0x1

    if-ne v10, v11, :cond_4

    move v11, v0

    goto :goto_2

    :cond_4
    move v11, v10

    :goto_2
    move v10, v11

    .line 1514
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onIncomingCall: put cmc getMdecLineSlotIndex: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    const-string v11, "com.samsung.telephony.extra.CMC_PHONE_ID"

    invoke-virtual {v5, v11, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1521
    .end local v6    # "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    .end local v7    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v8    # "mdecType":I
    .end local v9    # "sessionId":I
    .end local v10    # "mdecLineSlotIndex":I
    :cond_5
    goto :goto_3

    .line 1519
    :catch_0
    move-exception v6

    .line 1520
    .local v6, "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1524
    .end local v6    # "e":Landroid/os/RemoteException;
    :goto_3
    :try_start_1
    iget-object v6, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->this$0:Lcom/google/ims/GoogleImsService;

    invoke-static {v6}, Lcom/google/ims/GoogleImsService;->access$500(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;

    move-result-object v6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/ims/internal/ISecImsMmTelEventListener;

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v7

    invoke-interface {v6, p2, v7}, Lcom/android/ims/internal/ISecImsMmTelEventListener;->onIncomingCall(ILandroid/os/Bundle;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1528
    goto :goto_4

    .line 1525
    :catch_1
    move-exception v6

    .line 1526
    .restart local v6    # "e":Landroid/os/RemoteException;
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1527
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 1530
    .end local v3    # "key":Ljava/lang/Integer;
    .end local v4    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v5    # "fillIn":Landroid/content/Intent;
    .end local v6    # "e":Landroid/os/RemoteException;
    :cond_6
    :goto_4
    goto/16 :goto_0

    .line 1531
    :cond_7
    return-void
.end method

.method public removeCallback(ILandroid/telephony/ims/aidl/IImsRegistrationCallback;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "callback"    # Landroid/telephony/ims/aidl/IImsRegistrationCallback;

    .line 1382
    iget-object v0, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1383
    iget-object v0, p0, Lcom/google/ims/GoogleImsService$ImsNotifier;->mRegistrationCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p2}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1385
    :cond_0
    return-void
.end method
