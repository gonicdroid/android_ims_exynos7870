.class public Lcom/sec/internal/ims/openapi/OpenApiServiceModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "OpenApiServiceModule.java"


# static fields
.field private static final EVENT_INCOMING_SIP_MESSAGE:I = 0x64

.field private static final EVENT_SIP_DIALOG_SEND_SIP_RESP:I = 0x65

.field private static final LOG_TAG:Ljava/lang/String; = "OpenApiServiceModule"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDialogEventListener:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/IDialogEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mImsCallEventListener:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/volte2/IImsCallEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mImsService:Lcom/sec/ims/IImsService;

.field private mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

.field private mRegMan:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

.field private mRegiListener:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/IImsRegistrationListener;",
            ">;"
        }
    .end annotation
.end field

.field private mRegistrationId:I

.field private mSipDialogListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/openapi/ISipDialogListener;",
            ">;"
        }
    .end annotation
.end field

.field private mVolteService:Lcom/sec/ims/volte2/IVolteService;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 77
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    .line 60
    iput-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    .line 67
    iput-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegMan:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 68
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegistrationId:I

    .line 69
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDialogEventListener:Ljava/util/ArrayList;

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegiListener:Ljava/util/ArrayList;

    .line 74
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsCallEventListener:Ljava/util/ArrayList;

    .line 78
    iput-object p2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mContext:Landroid/content/Context;

    .line 79
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getRawSipHandler()Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

    .line 80
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegMan:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 81
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

    const/16 v2, 0x64

    invoke-interface {v1, p0, v2, v0}, Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;->registerForEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 82
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Landroid/os/RemoteCallbackList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Lcom/sec/ims/volte2/IVolteService;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;Lcom/sec/ims/volte2/IVolteService;)Lcom/sec/ims/volte2/IVolteService;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;
    .param p1, "x1"    # Lcom/sec/ims/volte2/IVolteService;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsCallEventListener:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Lcom/sec/ims/IImsService;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;Lcom/sec/ims/IImsService;)Lcom/sec/ims/IImsService;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;
    .param p1, "x1"    # Lcom/sec/ims/IImsService;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    return-object p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDialogEventListener:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/openapi/OpenApiServiceModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegiListener:Ljava/util/ArrayList;

    return-object v0
.end method

.method private connectImsService()V
    .locals 5

    .line 312
    const-string v0, "OpenApiServiceModule"

    const-string v1, "connectImsService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    if-eqz v0, :cond_0

    .line 316
    return-void

    .line 319
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 320
    .local v0, "serviceIntent":Landroid/content/Intent;
    const-string v1, "com.sec.imsservice"

    const-string v2, "com.sec.internal.ims.imsservice.ImsService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 323
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$3;-><init>(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)V

    const/4 v3, 0x1

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v1, v0, v2, v3, v4}, Lcom/sec/ims/extensions/ContextExt;->bindServiceAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    .line 355
    return-void
.end method

.method private connectVoLteService()V
    .locals 5

    .line 273
    const-string v0, "OpenApiServiceModule"

    const-string v1, "connectVoLteService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    if-eqz v0, :cond_0

    .line 277
    return-void

    .line 280
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 281
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.imsservice"

    const-string v2, "com.sec.internal.ims.imsservice.VolteService2"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 284
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$2;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$2;-><init>(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;)V

    const/4 v3, 0x1

    sget-object v4, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v1, v0, v2, v3, v4}, Lcom/sec/ims/extensions/ContextExt;->bindServiceAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    .line 309
    return-void
.end method

.method private onSipMessageReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 8
    .param p1, "ar"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 229
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 230
    .local v0, "sipMsg":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    monitor-enter v1

    .line 231
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 232
    .local v2, "length":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v2, :cond_0

    .line 233
    iget-object v4, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/openapi/ISipDialogListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    .local v4, "listener":Lcom/sec/ims/openapi/ISipDialogListener;
    :try_start_1
    invoke-interface {v4, v0}, Lcom/sec/ims/openapi/ISipDialogListener;->onSipReceived(Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 239
    goto :goto_1

    .line 236
    :catch_0
    move-exception v5

    .line 237
    .local v5, "e":Landroid/os/RemoteException;
    :try_start_2
    const-string v6, "OpenApiServiceModule"

    const-string v7, "failed notify incoming sip message"

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    nop

    .line 232
    .end local v4    # "listener":Lcom/sec/ims/openapi/ISipDialogListener;
    .end local v5    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 241
    .end local v3    # "i":I
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 242
    .end local v2    # "length":I
    monitor-exit v1

    .line 243
    return-void

    .line 242
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method


# virtual methods
.method public deregisterAdhocProfile(I)V
    .locals 1
    .param p1, "id"    # I

    .line 370
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    invoke-interface {v0, p1}, Lcom/sec/ims/IImsService;->deregisterAdhocProfile(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 374
    goto :goto_0

    .line 371
    :catch_0
    move-exception v0

    .line 373
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 375
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 2

    .line 510
    iget v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegistrationId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 511
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegistrationId:I

    .line 512
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 511
    return-object v0

    .line 514
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPullingSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1
    .param p1, "callId"    # I

    .line 444
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->getPullingSession(I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 445
    :catch_0
    move-exception v0

    .line 446
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 448
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 2

    .line 86
    const-string v0, "mmtel"

    const-string/jumbo v1, "presence"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSession(I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1
    .param p1, "callId"    # I

    .line 453
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->getSession(I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 454
    :catch_0
    move-exception v0

    .line 455
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 457
    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 248
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 252
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: what "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OpenApiServiceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_1

    const/16 v1, 0x65

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 260
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 261
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 262
    .local v1, "sipMessage":Ljava/lang/String;
    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/openapi/ISipDialogListener;

    .line 264
    .local v2, "listener":Lcom/sec/ims/openapi/ISipDialogListener;
    :try_start_0
    invoke-interface {v2, v1}, Lcom/sec/ims/openapi/ISipDialogListener;->onSipReceived(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    goto :goto_0

    .line 265
    :catch_0
    move-exception v3

    .line 266
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_0

    .line 257
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v1    # "sipMessage":Ljava/lang/String;
    .end local v2    # "listener":Lcom/sec/ims/openapi/ISipDialogListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->onSipMessageReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 258
    nop

    .line 270
    :goto_0
    return-void
.end method

.method public makeCall(ILjava/lang/String;Ljava/lang/String;IZLjava/util/List;I)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 6
    .param p1, "regId"    # I
    .param p2, "dialFrom"    # Ljava/lang/String;
    .param p3, "dialTo"    # Ljava/lang/String;
    .param p4, "callType"    # I
    .param p5, "isMdmnCall"    # Z
    .param p7, "mdecBoundSessionId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/sec/ims/volte2/IImsCallSession;"
        }
    .end annotation

    .line 392
    .local p6, "p2p":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    const/4 v2, 0x0

    invoke-interface {v1, v2, p4}, Lcom/sec/ims/volte2/IVolteService;->createCallProfile(II)Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v1

    .line 393
    .local v1, "profile":Lcom/sec/ims/volte2/data/CallProfile;
    if-eqz p5, :cond_0

    .line 394
    invoke-virtual {v1, p3}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 395
    invoke-virtual {v1, p2}, Lcom/sec/ims/volte2/data/CallProfile;->setLetteringText(Ljava/lang/String;)V

    .line 396
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sip:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_0

    .line 398
    :cond_0
    invoke-virtual {v1, p3}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 399
    invoke-static {p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 401
    :goto_0
    invoke-virtual {v1, p5}, Lcom/sec/ims/volte2/data/CallProfile;->setSamsungMdmnCall(Z)V

    .line 402
    invoke-virtual {v1, p6}, Lcom/sec/ims/volte2/data/CallProfile;->setP2p(Ljava/util/List;)V

    .line 403
    invoke-virtual {v1, p7}, Lcom/sec/ims/volte2/data/CallProfile;->setMdecBoundSessionId(I)V

    .line 405
    iget-object v3, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v3, p7}, Lcom/sec/ims/volte2/IVolteService;->getMdecTypeWithSessionId(I)I

    move-result v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v4, 0x1

    const-string v5, "OpenApiServiceModule"

    if-ne v3, v4, :cond_2

    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    .line 406
    invoke-interface {v3, p1}, Lcom/sec/ims/volte2/IVolteService;->getMdecTypeWithRegId(I)I

    move-result v3

    if-nez v3, :cond_2

    .line 408
    iget-object v3, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Lcom/sec/ims/volte2/IVolteService;->updateEccUrn(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V

    .line 409
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UpdateECCUrn : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    const-string/jumbo v2, "urn:service:sos"

    invoke-virtual {v1}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 413
    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    goto :goto_1

    .line 415
    :cond_1
    invoke-virtual {v1, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 421
    :cond_2
    :goto_1
    nop

    .line 423
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "makeCall - to ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] profile [ "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " ] isMdmnCall="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mdecBoundSessionId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v2, v1, p1}, Lcom/sec/ims/volte2/IVolteService;->createSessionWithRegId(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v2

    .line 428
    .local v2, "session":Lcom/sec/ims/volte2/IImsCallSession;
    if-nez v2, :cond_3

    .line 429
    const-string v3, "makeCall : session not created"

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    return-object v0

    .line 433
    :cond_3
    invoke-interface {v2, p3, v0}, Lcom/sec/ims/volte2/IImsCallSession;->start(Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)I
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 434
    return-object v2

    .line 435
    .end local v2    # "session":Lcom/sec/ims/volte2/IImsCallSession;
    :catch_0
    move-exception v2

    .line 436
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 438
    .end local v2    # "e":Landroid/os/RemoteException;
    return-object v0

    .line 418
    .end local v1    # "profile":Lcom/sec/ims/volte2/data/CallProfile;
    :catch_1
    move-exception v1

    .line 419
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 420
    return-object v0
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 119
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 120
    const-string v0, "OpenApiServiceModule"

    const-string v1, "onDeregistered:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegistrationId:I

    .line 122
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 123
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 115
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 101
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 102
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    const-string v0, "OpenApiServiceModule"

    const-string v1, "Ignoring Emergency registration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    return-void

    .line 107
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 108
    .local v0, "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v0, :cond_1

    .line 109
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegistrationId:I

    .line 111
    :cond_1
    return-void
.end method

.method public pullCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "dialogId"    # Ljava/lang/String;

    .line 486
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    invoke-interface {v0, p1, p2}, Lcom/sec/ims/IImsService;->transferCall(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 489
    goto :goto_0

    .line 487
    :catch_0
    move-exception v0

    .line 488
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 490
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public pushCall(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "callId"    # I
    .param p2, "msisdn"    # Ljava/lang/String;
    .param p3, "targetDevice"    # Ljava/lang/String;

    .line 478
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->getSession(I)Lcom/sec/ims/volte2/IImsCallSession;

    move-result-object v0

    invoke-interface {v0, p2, p3}, Lcom/sec/ims/volte2/IImsCallSession;->transfer(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 481
    goto :goto_0

    .line 479
    :catch_0
    move-exception v0

    .line 480
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 482
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public registerAdhocProfile(Lcom/sec/ims/settings/ImsProfile;)I
    .locals 1
    .param p1, "imsProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 359
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    invoke-interface {v0, p1}, Lcom/sec/ims/IImsService;->registerAdhocProfile(Lcom/sec/ims/settings/ImsProfile;)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 360
    :catch_0
    move-exception v0

    .line 362
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 365
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method

.method public registerDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IDialogEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    if-eqz v0, :cond_0

    .line 128
    iget v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDefaultPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/sec/ims/IImsService;->registerDialogEventListener(ILcom/sec/ims/IDialogEventListener;)V

    goto :goto_0

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDialogEventListener:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    :goto_0
    return-void
.end method

.method public registerImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;

    .line 192
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    if-eqz v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->registerForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V

    goto :goto_0

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsCallEventListener:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    :goto_0
    goto :goto_1

    .line 197
    :catch_0
    move-exception v0

    .line 198
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 200
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method public registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 141
    const-string v0, "OpenApiServiceModule"

    const-string/jumbo v1, "registerImsRegistrationListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    if-eqz v0, :cond_0

    .line 143
    invoke-interface {v0, p1}, Lcom/sec/ims/IImsService;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    goto :goto_0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegiListener:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    :goto_0
    return-void
.end method

.method public registerIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 162
    :try_start_0
    invoke-interface {p1}, Lcom/sec/ims/openapi/ISipDialogListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$1;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule$1;-><init>(Lcom/sec/internal/ims/openapi/OpenApiServiceModule;Lcom/sec/ims/openapi/ISipDialogListener;)V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    goto :goto_0

    .line 172
    :catch_0
    move-exception v0

    .line 173
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 175
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 176
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 177
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 178
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;->openSipDialog(Z)V

    .line 179
    return-void

    .line 177
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public requestFakeCallEstablished(I)V
    .locals 1
    .param p1, "sessionId"    # I

    .line 470
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->requestFakeCallEstablished(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 473
    goto :goto_0

    .line 471
    :catch_0
    move-exception v0

    .line 472
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 474
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public requestFakeEnd(I)V
    .locals 1
    .param p1, "sessionId"    # I

    .line 462
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->requestFakeCallEnd(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 465
    goto :goto_0

    .line 463
    :catch_0
    move-exception v0

    .line 464
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 466
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public sendPublishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6
    .param p1, "regId"    # I
    .param p2, "origUri"    # Ljava/lang/String;
    .param p3, "dispName"    # Ljava/lang/String;
    .param p4, "xmlBody"    # Ljava/lang/String;
    .param p5, "expires"    # I

    .line 495
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/sec/ims/volte2/IVolteService;->publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 498
    goto :goto_0

    .line 496
    :catch_0
    move-exception v0

    .line 497
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 499
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public sendSip(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Lcom/sec/ims/openapi/ISipDialogListener;)Z
    .locals 4
    .param p1, "impu"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "sipMessage"    # Ljava/lang/String;
    .param p3, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 211
    invoke-virtual {p0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 212
    .local v0, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    const-string v1, "OpenApiServiceModule"

    const-string/jumbo v2, "sendSip API"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    if-nez v0, :cond_0

    .line 214
    const/4 v1, 0x0

    return v1

    .line 216
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v2

    const/16 v3, 0x65

    .line 217
    invoke-virtual {p0, v3, p3}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 216
    invoke-interface {v1, v2, p2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;->sendSip(ILjava/lang/String;Landroid/os/Message;)Z

    move-result v1

    return v1
.end method

.method public setFeatureTags([Ljava/lang/String;)V
    .locals 2
    .param p1, "featureTags"    # [Ljava/lang/String;

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setFeatureTags: featureTags["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OpenApiServiceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRegMan:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->setThirdPartyFeatureTags([Ljava/lang/String;)V

    .line 158
    return-void
.end method

.method public setIsMdmnPrimaryDevice(Z)V
    .locals 1
    .param p1, "value"    # Z

    .line 503
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->setIsMdmnPrimaryDevice(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 506
    goto :goto_0

    .line 504
    :catch_0
    move-exception v0

    .line 505
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 507
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public setupMediaPath([Ljava/lang/String;)V
    .locals 5
    .param p1, "remoteIp"    # [Ljava/lang/String;

    .line 221
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    .line 222
    .local v0, "pdncontroller":Lcom/sec/internal/ims/imsservice/PdnController;
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 223
    .local v3, "address":Ljava/lang/String;
    const/16 v4, 0xb

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->requestRouteToHostAddress(ILjava/lang/String;)Z

    .line 222
    .end local v3    # "address":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 226
    :cond_0
    return-void
.end method

.method public start()V
    .locals 0

    .line 94
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->connectVoLteService()V

    .line 96
    invoke-direct {p0}, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->connectImsService()V

    .line 97
    return-void
.end method

.method public unregisterDialogEventListener(Lcom/sec/ims/IDialogEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IDialogEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    iget v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mDefaultPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/sec/ims/IImsService;->unregisterDialogEventListener(ILcom/sec/ims/IDialogEventListener;)V

    .line 137
    return-void
.end method

.method public unregisterImsCallEventListener(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/ims/volte2/IImsCallEventListener;

    .line 204
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mVolteService:Lcom/sec/ims/volte2/IVolteService;

    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IVolteService;->deregisterForCallStateEvent(Lcom/sec/ims/volte2/IImsCallEventListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    goto :goto_0

    .line 205
    :catch_0
    move-exception v0

    .line 206
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 208
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    const-string v0, "OpenApiServiceModule"

    const-string/jumbo v1, "unregisterImsRegistrationListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    invoke-interface {v0, p1}, Lcom/sec/ims/IImsService;->unregisterImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 153
    return-void
.end method

.method public unregisterIncomingSipMessageListener(Lcom/sec/ims/openapi/ISipDialogListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/openapi/ISipDialogListener;

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    monitor-enter v0

    .line 183
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 184
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mSipDialogListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mRawSipIntf:Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;->openSipDialog(Z)V

    .line 188
    :cond_0
    return-void

    .line 184
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public updateRegistration(Lcom/sec/ims/settings/ImsProfile;)I
    .locals 1
    .param p1, "imsProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 379
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/openapi/OpenApiServiceModule;->mImsService:Lcom/sec/ims/IImsService;

    invoke-interface {v0, p1}, Lcom/sec/ims/IImsService;->updateRegistration(Lcom/sec/ims/settings/ImsProfile;)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 380
    :catch_0
    move-exception v0

    .line 381
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 384
    .end local v0    # "e":Ljava/lang/Exception;
    const/4 v0, -0x1

    return v0
.end method
