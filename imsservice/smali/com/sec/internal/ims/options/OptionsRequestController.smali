.class public Lcom/sec/internal/ims/options/OptionsRequestController;
.super Landroid/os/Handler;
.source "OptionsRequestController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;,
        Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    }
.end annotation


# static fields
.field private static final EVENT_OPTIONS_EVENT:I = 0x3

.field private static final EVENT_PROCESS_QUEUE:I = 0x1

.field private static final EVENT_PUSH_REQUEST:I = 0x2

.field private static final EVENT_PUSH_RESPONSE:I = 0x5

.field private static final EVENT_SEND_CAPEX_RESPONSE_COMPLETE:I = 0x6

.field private static final EVENT_SET_OWN_CAPABILITIES:I = 0x4

.field private static final LOG_TAG:Ljava/lang/String; = "OptionsReqController"

.field private static final MAX_OPTIONS_REQ:I = 0xf

.field private static final OPTIONS_PROCESS_TIMEOUT:I = 0x1e


# instance fields
.field private mListener:Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;

.field private mProcessingRequests:I

.field private mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;",
            ">;"
        }
    .end annotation
.end field

.field mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 69
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 49
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 59
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    .line 67
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mListener:Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;

    .line 70
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getOptionsHandler()Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    .line 71
    new-instance v0, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 72
    return-void
.end method

.method private OnSendCapexReponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)V
    .locals 7
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "txID"    # Ljava/lang/String;
    .param p5, "lastSeen"    # I
    .param p6, "phoneId"    # I
    .param p7, "extFeature"    # Ljava/lang/String;

    .line 178
    new-instance v6, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    move-object v0, v6

    move-object v1, p1

    move-wide v2, p2

    move v4, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;-><init>(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)V

    .line 179
    .local v0, "optionsReq":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setIncoming(Z)V

    .line 180
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OnSendCapexReponse: txID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OptionsReqController"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setTxId(Ljava/lang/String;)V

    .line 182
    invoke-virtual {v0, p5}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setLastSeen(I)V

    .line 183
    invoke-virtual {v0, p7}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setExtFeature(Ljava/lang/String;)V

    .line 184
    iget-object v2, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 185
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendEmptyMessage(I)Z

    .line 186
    return-void
.end method

.method private completeRequest(Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;)V
    .locals 2
    .param p1, "req"    # Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "completeRequest: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionsReqController"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 266
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setState(I)V

    .line 267
    iget v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    .line 268
    return-void
.end method

.method private failedRequest(Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;)V
    .locals 2
    .param p1, "req"    # Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failedRequest: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionsReqController"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 258
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setState(I)V

    .line 259
    iget v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    .line 260
    return-void
.end method

.method private findOptionsRequest(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 239
    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/sec/internal/ims/options/OptionsRequestController;->findRequest(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    move-result-object v0

    return-object v0
.end method

.method private findRequest(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "state"    # I
    .param p3, "phoneId"    # I

    .line 243
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 244
    .local v1, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getPhoneId()I

    move-result v2

    if-ne v2, p3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/sec/internal/ims/util/UriUtil;->equals(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 245
    if-ltz p2, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getState()I

    move-result v2

    if-eq v2, p2, :cond_0

    .line 246
    goto :goto_0

    .line 248
    :cond_0
    return-object v1

    .line 250
    .end local v1    # "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    :cond_1
    goto :goto_0

    .line 251
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private handleSendCapexResponseComplete(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 4
    .param p1, "ret"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 356
    const-string v0, "onOptionsEvent: handleSendCapexResponseComplete."

    const-string v1, "OptionsReqController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    iget-object v2, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 358
    .local v2, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    if-eqz v2, :cond_0

    .line 359
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getTxId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getState()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getTimestamp()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/options/OptionsRequestController;->completeRequest(Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;)V

    .line 363
    :cond_0
    return-void
.end method

.method private handleSetOwnCapabilities(JI)V
    .locals 1
    .param p1, "features"    # J
    .param p3, "phoneId"    # I

    .line 366
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    invoke-interface {v0, p1, p2, p3}, Lcom/sec/internal/ims/options/IOptionsServiceInterface;->setOwnCapabilities(JI)V

    .line 367
    return-void
.end method

.method private onOptionsEvent(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 10
    .param p1, "ret"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 271
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/options/OptionsEvent;

    .line 272
    .local v0, "event":Lcom/sec/internal/ims/options/OptionsEvent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getPhoneId()I

    move-result v1

    .line 274
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "OptionsReqController"

    const/4 v4, -0x1

    if-ne v2, v4, :cond_0

    .line 275
    const-string v2, "onOptionsEvent: registration is null. bail."

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return-void

    .line 279
    :cond_0
    const/4 v2, -0x1

    .line 281
    .local v2, "mHandle":I
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 282
    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move v2, v4

    .line 286
    nop

    .line 289
    const/4 v4, 0x0

    .line 291
    .local v4, "impu":Lcom/sec/ims/util/ImsUri;
    :try_start_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 292
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v4, v5

    .line 296
    nop

    .line 298
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 300
    .local v5, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onOptionsEvent: event "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onOptionsEvent: mRegistrationId "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onOptionsEvent: getHandle() "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onOptionsEvent: event.getSessionId() "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getSessionId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->isResponse()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 307
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getReason()Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;->FORBIDDEN_403:Lcom/sec/internal/ims/options/OptionsEvent$OptionsFailureReason;

    if-ne v6, v7, :cond_1

    .line 308
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v6

    .line 309
    .local v6, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v7

    .line 311
    .local v7, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v7, :cond_1

    .line 312
    const-string v8, "403 forbidden response w/o warning header"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    new-instance v3, Lcom/sec/ims/util/SipError;

    const/16 v8, 0x193

    const-string v9, "Forbidden"

    invoke-direct {v3, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const-string/jumbo v8, "options"

    invoke-virtual {v7, v8, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 318
    .end local v6    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v7    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_1
    const/4 v3, 0x1

    invoke-direct {p0, v5, v3, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->findRequest(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    move-result-object v3

    .line 319
    .local v3, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    if-eqz v3, :cond_2

    .line 321
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/options/OptionsRequestController;->completeRequest(Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;)V

    .line 324
    :cond_2
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v6

    sget-object v7, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v6, v7, :cond_4

    .line 325
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getFeatures()J

    move-result-wide v6

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    and-long/2addr v6, v8

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    cmp-long v6, v6, v8

    if-nez v6, :cond_4

    .line 327
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getPAssertedIdSet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 328
    .local v7, "pAssertedIdentity":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v8

    sget-object v9, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v8, v9, :cond_3

    .line 329
    invoke-static {}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->getInstance()Lcom/sec/internal/ims/options/BotServiceIdTranslator;

    move-result-object v6

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v8

    .line 330
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    .line 329
    invoke-virtual {v6, v8, v9}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->register(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    goto :goto_1

    .line 333
    .end local v7    # "pAssertedIdentity":Lcom/sec/ims/util/ImsUri;
    :cond_3
    goto :goto_0

    .line 336
    .end local v3    # "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    :cond_4
    :goto_1
    goto :goto_2

    .line 337
    :cond_5
    invoke-static {v5}, Lcom/sec/internal/ims/util/UriUtil;->hasMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 338
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getFeatures()J

    move-result-wide v6

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    and-long/2addr v6, v8

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    cmp-long v6, v6, v8

    if-eqz v6, :cond_6

    .line 339
    return-void

    .line 342
    :cond_6
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsEvent;->getSessionId()I

    move-result v6

    if-eq v2, v6, :cond_7

    .line 343
    const-string v6, "onOptionsEvent: event.getSessionId()!= event.getSessionId()"

    invoke-static {v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    return-void

    .line 348
    :cond_7
    :goto_2
    iget-object v3, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mListener:Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;

    if-eqz v3, :cond_8

    .line 349
    invoke-interface {v3, v0}, Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;->onCapabilityUpdate(Lcom/sec/internal/ims/options/OptionsEvent;)V

    .line 352
    :cond_8
    invoke-direct {p0}, Lcom/sec/internal/ims/options/OptionsRequestController;->process()V

    .line 353
    return-void

    .line 293
    .end local v5    # "uri":Lcom/sec/ims/util/ImsUri;
    :catch_0
    move-exception v5

    .line 294
    .local v5, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onOptionsEvent: getImpuList is IndexOutOfBoundsException bail."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    return-void

    .line 283
    .end local v4    # "impu":Lcom/sec/ims/util/ImsUri;
    .end local v5    # "e":Ljava/lang/IndexOutOfBoundsException;
    :catch_1
    move-exception v4

    .line 284
    .local v4, "e":Ljava/lang/NullPointerException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onOptionsEvent: getRegistrationInfo is Null"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " mRegistrationId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    return-void
.end method

.method private onRequestCapabilityExchange(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;I)V
    .locals 9
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "extFeature"    # Ljava/lang/String;
    .param p5, "phoneId"    # I

    .line 149
    invoke-direct {p0, p1, p5}, Lcom/sec/internal/ims/options/OptionsRequestController;->findOptionsRequest(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    move-result-object v0

    .line 150
    .local v0, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    if-eqz v0, :cond_3

    .line 151
    const-wide/16 v1, 0x0

    .line 152
    .local v1, "diff":J
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 153
    .local v3, "current":Ljava/util/Date;
    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getTimestamp()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 154
    .end local v1    # "diff":J
    .local v4, "diff":J
    const-wide/16 v1, 0x7530

    cmp-long v1, v4, v1

    const-string v2, "OptionsReqController"

    if-lez v1, :cond_0

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onRequestCapabilityExchange: options timeout diff = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ms, set failed"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->failedRequest(Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;)V

    goto :goto_0

    .line 159
    :cond_0
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v6, v1

    cmp-long v1, p2, v6

    const-string v6, "onRequestCapabilityExchange: already requested."

    if-eqz v1, :cond_2

    .line 160
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getMyFeatures()J

    move-result-wide v7

    cmp-long v1, v7, p2

    if-nez v1, :cond_1

    .line 161
    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    return-void

    .line 164
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onRequestCapabilityExchange:diff myFeatures"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 167
    :cond_2
    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-void

    .line 172
    .end local v3    # "current":Ljava/util/Date;
    .end local v4    # "diff":J
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v8, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    move-object v2, v8

    move-object v3, p1

    move-wide v4, p2

    move v6, p5

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;-><init>(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendEmptyMessage(I)Z

    .line 174
    return-void
.end method

.method private process()V
    .locals 14

    .line 207
    const-string v0, "OptionsReqController"

    const-string/jumbo v1, "process requestQueue."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 210
    return-void

    .line 213
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 215
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;>;"
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 216
    .local v2, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getState()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_4

    .line 217
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getState()I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_2

    .line 218
    goto :goto_1

    .line 221
    :cond_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->isIncoming()Z

    move-result v3

    if-nez v3, :cond_3

    .line 222
    iget-object v5, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getMyFeatures()J

    move-result-wide v7

    .line 223
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getPhoneId()I

    move-result v9

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getExtFeature()Ljava/lang/String;

    move-result-object v10

    .line 222
    invoke-interface/range {v5 .. v10}, Lcom/sec/internal/ims/options/IOptionsServiceInterface;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)V

    goto :goto_0

    .line 225
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sending Response"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getTxId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    iget-object v5, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getMyFeatures()J

    move-result-wide v7

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getTxId()Ljava/lang/String;

    move-result-object v9

    .line 227
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getLastSeen()I

    move-result v10

    const/4 v3, 0x6

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/options/OptionsRequestController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v11

    .line 228
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getPhoneId()I

    move-result v12

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getExtFeature()Ljava/lang/String;

    move-result-object v13

    .line 226
    invoke-interface/range {v5 .. v13}, Lcom/sec/internal/ims/options/IOptionsServiceInterface;->sendCapexResponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;ILandroid/os/Message;ILjava/lang/String;)V

    .line 232
    :goto_0
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->setState(I)V

    .line 233
    iget v3, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    add-int/2addr v3, v4

    iput v3, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    .line 235
    .end local v2    # "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    iget v2, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mProcessingRequests:I

    const/16 v3, 0xf

    if-lt v2, v3, :cond_1

    .line 236
    :cond_5
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 371
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "EXTFEATURE"

    const-string v2, "FEATURES"

    const-string v3, "URI"

    packed-switch v0, :pswitch_data_0

    .line 402
    const-string v0, "OptionsReqController"

    const-string v1, "handleMessage: Undefined message."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 398
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->handleSendCapexResponseComplete(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 399
    goto/16 :goto_0

    .line 391
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 392
    .local v0, "b1":Landroid/os/Bundle;
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 393
    const-string v2, "TXID"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    const-string v2, "LASTSEEN"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget v10, p1, Landroid/os/Message;->arg1:I

    .line 394
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljava/lang/String;

    .line 392
    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lcom/sec/internal/ims/options/OptionsRequestController;->OnSendCapexReponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)V

    .line 395
    goto :goto_0

    .line 387
    .end local v0    # "b1":Landroid/os/Bundle;
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/OptionsRequestController;->handleSetOwnCapabilities(JI)V

    .line 388
    goto :goto_0

    .line 383
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->onOptionsEvent(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 384
    goto :goto_0

    .line 373
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    .line 374
    .local v0, "b":Landroid/os/Bundle;
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 375
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    iget v9, p1, Landroid/os/Message;->arg1:I

    .line 374
    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/options/OptionsRequestController;->onRequestCapabilityExchange(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;I)V

    .line 376
    goto :goto_0

    .line 379
    .end local v0    # "b":Landroid/os/Bundle;
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/options/OptionsRequestController;->process()V

    .line 380
    nop

    .line 405
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public init()V
    .locals 3

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mService:Lcom/sec/internal/ims/options/IOptionsServiceInterface;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/options/IOptionsServiceInterface;->registerForOptionsEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 76
    return-void
.end method

.method public registerOptionsEvent(Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;

    .line 79
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mListener:Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;

    .line 80
    return-void
.end method

.method public requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;JILjava/lang/String;)Z
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "phoneId"    # I
    .param p5, "extFeature"    # Ljava/lang/String;

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestCapabilityExchange: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "iari"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionsReqController"

    invoke-static {v1, p4, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 122
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 123
    .local v0, "b":Landroid/os/Bundle;
    const-string v1, "URI"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 124
    const-string v1, "FEATURES"

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 125
    const-string v1, "EXTFEATURE"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p4, v2, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendMessage(Landroid/os/Message;)Z

    .line 131
    const/4 v1, 0x1

    return v1
.end method

.method public sendCapexResponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)Z
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "myFeatures"    # J
    .param p4, "txId"    # Ljava/lang/String;
    .param p5, "lastSeen"    # I
    .param p6, "phoneId"    # I
    .param p7, "extFeature"    # Ljava/lang/String;

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendCapexResponse: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OptionsReqController"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 138
    .local v0, "b":Landroid/os/Bundle;
    const-string v1, "TXID"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    const-string v1, "FEATURES"

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 140
    const-string v1, "URI"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 141
    const-string v1, "LASTSEEN"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 142
    const-string v1, "EXTFEATURE"

    invoke-virtual {v0, v1, p7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p6, v2, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendMessage(Landroid/os/Message;)Z

    .line 144
    const/4 v1, 0x1

    return v1
.end method

.method public setImsDeRegistration(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 93
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "OptionsReqController"

    if-eqz p1, :cond_2

    .line 94
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    .line 95
    .local v2, "phoneId":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setImsDeRegistration: clearing requests queue for phoenId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;

    .line 98
    .local v3, "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    invoke-virtual {v3}, Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;->getPhoneId()I

    move-result v4

    if-ne v4, v2, :cond_0

    .line 99
    iget-object v4, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 101
    .end local v3    # "req":Lcom/sec/internal/ims/options/OptionsRequestController$OptionsRequest;
    :cond_0
    goto :goto_0

    .line 102
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 103
    .end local v2    # "phoneId":I
    goto :goto_2

    .line 104
    :cond_2
    const-string/jumbo v2, "setImsRegistration: ImsRegistration is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-object v1, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRequestQueue:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 106
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 107
    iget-object v2, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 106
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 110
    .end local v1    # "i":I
    :cond_3
    :goto_2
    return-void
.end method

.method public setImsRegistration(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 83
    if-nez p1, :cond_0

    .line 84
    const-string v0, "OptionsReqController"

    const-string/jumbo v1, "setImsRegistration: ImsRegistration is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsRequestController;->mRegistrationId:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    .line 87
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 86
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 90
    :goto_0
    return-void
.end method

.method public setOwnCapabilities(JI)V
    .locals 3
    .param p1, "features"    # J
    .param p3, "phoneId"    # I

    .line 113
    const-string v0, "OptionsReqController"

    const-string/jumbo v1, "setOwnCapabilities:"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 115
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p3, v2, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/OptionsRequestController;->sendMessage(Landroid/os/Message;)Z

    .line 116
    return-void
.end method
