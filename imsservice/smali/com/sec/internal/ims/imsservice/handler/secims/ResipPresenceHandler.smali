.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;
.super Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;
.source "ResipPresenceHandler.java"


# static fields
.field public static final EVENT_PRESENCE_NOTIFY:I = 0x67

.field public static final EVENT_PRESENCE_PUBLISH_RESPONSE:I = 0x65

.field public static final EVENT_PRESENCE_SUBSCRIBE_RESPONSE:I = 0x66

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mCallbackMessageToSubscriptionId:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/Message;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMno:Lcom/sec/internal/ims/util/Mno;

.field private mPresenceInfoRegistrant:Lcom/sec/internal/ims/util/Registrant;

.field private final mPresenceServiceHandles:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mPublishResponseRegistrant:Lcom/sec/internal/ims/util/Registrant;

.field private mRequestCallbackMessages:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/Message;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

.field private mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;

    .line 65
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    .line 64
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 84
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;-><init>(Landroid/os/Looper;)V

    .line 71
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 76
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceInfoRegistrant:Lcom/sec/internal/ims/util/Registrant;

    .line 77
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPublishResponseRegistrant:Lcom/sec/internal/ims/util/Registrant;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    .line 86
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    .line 88
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 89
    .local v0, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 90
    .local v1, "phoneCount":I
    new-instance v2, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceServiceHandles:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 91
    return-void
.end method

.method private callbackPresenceResponse(Landroid/os/Message;Lcom/sec/internal/ims/presence/PresenceResponse;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "pr"    # Lcom/sec/internal/ims/presence/PresenceResponse;

    .line 191
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 192
    .local v0, "onComplete":Landroid/os/Message;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    if-eqz v0, :cond_0

    .line 194
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "callbackPresenceResponse() : callback found"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 196
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 198
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "callbackPresenceResponse() : cannot find callback"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :goto_0
    return-void
.end method

.method private getPresenceResponse(Landroid/os/Message;)Lcom/sec/internal/ims/presence/PresenceResponse;
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 203
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 204
    .local v0, "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->handle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 205
    .local v1, "userAgent":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    .line 206
    .local v2, "phoneId":I
    if-eqz v1, :cond_0

    .line 207
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    .line 209
    :cond_0
    new-instance v9, Lcom/sec/internal/ims/presence/PresenceResponse;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->result()I

    move-result v3

    if-nez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    move v4, v3

    .line 210
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->sipError()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->errorStr()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move-object v3, v9

    move v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/presence/PresenceResponse;-><init>(ZILjava/lang/String;II)V

    .line 211
    .local v3, "pr":Lcom/sec/internal/ims/presence/PresenceResponse;
    return-object v3
.end method

.method private getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "handle"    # I

    .line 135
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 136
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private getUa(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 129
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 130
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private handleNewPresenceInfo(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 24
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 280
    move-object/from16 v1, p0

    const/4 v0, 0x0

    .line 281
    .local v0, "contactInfoListSize":I
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;

    invoke-direct {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;-><init>()V

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;

    .line 282
    .local v2, "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;->handle()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 283
    .local v4, "userAgent":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v5

    .line 284
    .local v5, "phoneId":I
    if-eqz v4, :cond_0

    .line 285
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v5

    .line 287
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;->contactInfoLength()I

    move-result v6

    .line 288
    .end local v0    # "contactInfoListSize":I
    .local v6, "contactInfoListSize":I
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleNewPresenceInfo(): subscriptionID = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;->subscriptionId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 288
    invoke-static {v0, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 290
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleNewPresenceInfo(): contactinfo size = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 292
    const/4 v0, 0x0

    move v7, v0

    .local v7, "index":I
    :goto_0
    if-ge v7, v6, :cond_12

    .line 293
    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;->contactInfo(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;

    move-result-object v8

    .line 294
    .local v8, "contactInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;
    if-nez v8, :cond_1

    .line 295
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "contact info is null for index: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v5, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 296
    move-object/from16 v20, v2

    goto/16 :goto_c

    .line 298
    :cond_1
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->serviceStatusLength()I

    move-result v9

    .line 299
    .local v9, "serviceStatusListSize":I
    new-instance v0, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v0, v5}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    move-object v10, v0

    .line 300
    .local v10, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->uri()Ljava/lang/String;

    move-result-object v11

    .line 301
    .local v11, "uri":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "handleNewPresenceInfo(): entity uri = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->uri()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    invoke-virtual {v10, v11}, Lcom/sec/ims/presence/PresenceInfo;->setUri(Ljava/lang/String;)V

    .line 304
    invoke-virtual {v10, v11}, Lcom/sec/ims/presence/PresenceInfo;->setTelUri(Ljava/lang/String;)V

    .line 305
    invoke-virtual {v10, v5}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneId(I)V

    .line 306
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;->subscriptionId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/sec/ims/presence/PresenceInfo;->setSubscriptionId(Ljava/lang/String;)V

    .line 307
    const/4 v0, 0x0

    .local v0, "statusListIndex":I
    :goto_1
    if-ge v0, v9, :cond_6

    .line 308
    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->serviceStatus(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;

    move-result-object v12

    .line 309
    .local v12, "serviceStatus":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;
    if-eqz v12, :cond_5

    .line 310
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->mediaCapabilitiesLength()I

    move-result v13

    .line 311
    .local v13, "listSize":I
    new-array v15, v13, [Ljava/lang/String;

    .line 312
    .local v15, "mediaCapabilities":[Ljava/lang/String;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_2
    if-ge v14, v13, :cond_2

    .line 313
    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->mediaCapabilities(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v14

    .line 312
    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 315
    .end local v14    # "i":I
    :cond_2
    nop

    .line 317
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->serviceId()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v2

    .end local v2    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .local v20, "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->version()Ljava/lang/String;

    move-result-object v2

    .line 316
    invoke-static {v14, v2, v15}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v2

    .line 319
    .local v2, "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    if-nez v2, :cond_3

    .line 321
    new-instance v21, Lcom/sec/ims/presence/ServiceTuple;

    sget v14, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    move-object/from16 v22, v2

    .end local v2    # "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    .local v22, "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    int-to-long v2, v14

    .line 323
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->serviceId()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->version()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v14, v21

    move-object/from16 v23, v15

    .end local v15    # "mediaCapabilities":[Ljava/lang/String;
    .local v23, "mediaCapabilities":[Ljava/lang/String;
    move-wide v15, v2

    move-object/from16 v19, v23

    invoke-direct/range {v14 .. v19}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    move-object/from16 v2, v21

    .end local v22    # "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    .restart local v2    # "serviceTuple":Lcom/sec/ims/presence/ServiceTuple;
    goto :goto_3

    .line 319
    .end local v23    # "mediaCapabilities":[Ljava/lang/String;
    .restart local v15    # "mediaCapabilities":[Ljava/lang/String;
    :cond_3
    move-object/from16 v22, v2

    move-object/from16 v23, v15

    .line 326
    .end local v15    # "mediaCapabilities":[Ljava/lang/String;
    .restart local v23    # "mediaCapabilities":[Ljava/lang/String;
    :goto_3
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->status()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->status()Ljava/lang/String;

    move-result-object v3

    const-string v14, ""

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 327
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;->status()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/ims/presence/ServiceTuple;->basicStatus:Ljava/lang/String;

    goto :goto_4

    .line 329
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v14, "handleNewPresenceInfo(): status is null"

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 331
    :goto_4
    invoke-virtual {v10, v2}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 332
    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "handleNewPresenceInfo(): "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/presence/ServiceTuple;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v5, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_5

    .line 309
    .end local v13    # "listSize":I
    .end local v20    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .end local v23    # "mediaCapabilities":[Ljava/lang/String;
    .local v2, "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    :cond_5
    move-object/from16 v20, v2

    .line 307
    .end local v2    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .end local v12    # "serviceStatus":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/PresenceServiceStatus;
    .restart local v20    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    :goto_5
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v3, p1

    move-object/from16 v2, v20

    goto/16 :goto_1

    .end local v20    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .restart local v2    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    :cond_6
    move-object/from16 v20, v2

    .line 335
    .end local v0    # "statusListIndex":I
    .end local v2    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .restart local v20    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->rawPidf()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 336
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->rawPidf()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/sec/ims/presence/PresenceInfo;->setPidf(Ljava/lang/String;)V

    goto :goto_6

    .line 338
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNewPresenceInfo(): empty pidf"

    invoke-static {v0, v5, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 346
    :goto_6
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleNewPresenceInfo: state - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", state reason - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionFailureReason()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 346
    invoke-static {v0, v5, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 349
    :try_start_0
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionState()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 350
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionState()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    .line 351
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionState;->name(I)Ljava/lang/String;

    move-result-object v2

    .line 350
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 352
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionFailureReason()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 353
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionFailureReason()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 354
    .local v0, "subscriptionFailureReason":Ljava/lang/String;
    const/4 v3, 0x6

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 355
    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v12, :cond_8

    .line 356
    new-instance v3, Lcom/sec/ims/presence/ServiceTuple;

    sget v12, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v12, v12

    invoke-direct {v3, v12, v13, v2, v2}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    goto/16 :goto_9

    .line 360
    :cond_8
    new-instance v3, Lcom/sec/ims/presence/ServiceTuple;

    sget v12, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v12, v12

    invoke-direct {v3, v12, v13, v2, v2}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    goto/16 :goto_9

    .line 363
    :cond_9
    const/4 v3, 0x3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->name(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v12, 0x0

    if-eqz v3, :cond_d

    .line 364
    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v13, :cond_a

    .line 365
    new-instance v3, Lcom/sec/ims/presence/ServiceTuple;

    sget v12, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v12, v12

    invoke-direct {v3, v12, v13, v2, v2}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    goto :goto_9

    .line 368
    :cond_a
    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v13, :cond_c

    iget-object v3, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v13, :cond_b

    goto :goto_7

    .line 372
    :cond_b
    invoke-virtual {v10, v12}, Lcom/sec/ims/presence/PresenceInfo;->setFetchState(Z)V

    goto :goto_9

    .line 369
    :cond_c
    :goto_7
    new-instance v3, Lcom/sec/ims/presence/ServiceTuple;

    sget v12, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v12, v12

    invoke-direct {v3, v12, v13, v2, v2}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    goto :goto_9

    .line 374
    :cond_d
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    const/4 v2, 0x5

    .line 375
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    const/4 v2, 0x2

    .line 376
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/SubscriptionFailureReason;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_8

    .line 379
    :cond_e
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "handleNewPresenceInfo: state failure reason - "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;->subscriptionFailureReason()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 379
    invoke-static {v2, v5, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_9

    .line 377
    :cond_f
    :goto_8
    invoke-virtual {v10, v12}, Lcom/sec/ims/presence/PresenceInfo;->setFetchState(Z)V

    .line 382
    .end local v0    # "subscriptionFailureReason":Ljava/lang/String;
    :goto_9
    goto :goto_a

    .line 383
    :cond_10
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleNewPresenceInfo: no reason"

    invoke-static {v0, v5, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 384
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 385
    new-instance v0, Lcom/sec/ims/presence/ServiceTuple;

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v12, v3

    invoke-direct {v0, v12, v13, v2, v2}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 392
    :cond_11
    :goto_a
    goto :goto_b

    .line 390
    :catch_0
    move-exception v0

    .line 391
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "State or Reason is not understandable."

    invoke-static {v2, v5, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 393
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_b
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceInfoRegistrant:Lcom/sec/internal/ims/util/Registrant;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/util/Registrant;->notifyResult(Ljava/lang/Object;)V

    .line 292
    .end local v8    # "contactInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ContactInfo;
    .end local v9    # "serviceStatusListSize":I
    .end local v10    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    .end local v11    # "uri":Ljava/lang/String;
    :goto_c
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, p1

    move-object/from16 v2, v20

    goto/16 :goto_0

    .line 395
    .end local v7    # "index":I
    .end local v20    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    .restart local v2    # "newPresenceInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/NewPresenceInfo;
    :cond_12
    return-void
.end method

.method private handleNotify(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 215
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 216
    .local v0, "notify":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->notifyid()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 233
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(): unexpected id"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 225
    :pswitch_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(), EVENT_SUBSCRIBE_STATUS."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handleSubscribeStatusUpdate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;Landroid/os/Message;)V

    .line 227
    goto :goto_0

    .line 222
    :pswitch_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(), NOTIFY_PRESENCE_UNPUBLISH_STATUS, just ignore..."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    goto :goto_0

    .line 218
    :pswitch_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(), EVENT_PUBLISH_STATUS."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handlePublishStatusUpdate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;Landroid/os/Message;)V

    .line 220
    goto :goto_0

    .line 229
    :pswitch_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleNotify(), EVENT_PRESENCE_SUBSCRIBE."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handleNewPresenceInfo(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    .line 231
    nop

    .line 235
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x32c9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handlePublishResponse(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 162
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getPresenceResponse(Landroid/os/Message;)Lcom/sec/internal/ims/presence/PresenceResponse;

    move-result-object v0

    .line 163
    .local v0, "pr":Lcom/sec/internal/ims/presence/PresenceResponse;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handlePublishResponse() isSuccess = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_0

    .line 165
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handlePublishResponse(): "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->callbackPresenceResponse(Landroid/os/Message;Lcom/sec/internal/ims/presence/PresenceResponse;)V

    goto :goto_0

    .line 169
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    :goto_0
    return-void
.end method

.method private handlePublishStatusUpdate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;Landroid/os/Message;)V
    .locals 18
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;
    .param p2, "msg"    # Landroid/os/Message;

    .line 238
    move-object/from16 v0, p0

    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;

    .line 239
    .local v1, "publishStatus":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->handle()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v3

    .line 240
    .local v3, "userAgent":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v4

    .line 241
    .local v4, "phoneId":I
    if-eqz v3, :cond_0

    .line 242
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v4

    .line 244
    :cond_0
    new-instance v17, Lcom/sec/internal/ims/presence/PublishPresenceResponse;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->isSuccess()Z

    move-result v6

    .line 245
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->sipErrorCode()J

    move-result-wide v7

    long-to-int v7, v7

    .line 246
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->sipErrorPhrase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->minExpires()J

    move-result-wide v9

    long-to-int v9, v9

    .line 247
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->etag()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->remoteExpires()J

    move-result-wide v11

    .line 248
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->isRefresh()Z

    move-result v13

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresencePublishStatus;->retryAfter()J

    move-result-wide v14

    move-object/from16 v5, v17

    move/from16 v16, v4

    invoke-direct/range {v5 .. v16}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;-><init>(ZILjava/lang/String;ILjava/lang/String;JZJI)V

    .line 249
    .local v5, "pr":Lcom/sec/internal/ims/presence/PublishPresenceResponse;
    sget-object v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handlePublishStatusUpdate: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPublishResponseRegistrant:Lcom/sec/internal/ims/util/Registrant;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/util/Registrant;->notifyResult(Ljava/lang/Object;)V

    .line 251
    return-void
.end method

.method private handleSubscribeResponse(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 176
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getPresenceResponse(Landroid/os/Message;)Lcom/sec/internal/ims/presence/PresenceResponse;

    move-result-object v0

    .line 177
    .local v0, "pr":Lcom/sec/internal/ims/presence/PresenceResponse;
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleSubscribeResponse() isSuccess = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 179
    .local v1, "callback":Landroid/os/Message;
    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v2

    if-nez v2, :cond_0

    .line 180
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v3, "handleSubscribeResponse(): "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->callbackPresenceResponse(Landroid/os/Message;Lcom/sec/internal/ims/presence/PresenceResponse;)V

    goto :goto_0

    .line 185
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    :goto_0
    return-void
.end method

.method private handleSubscribeStatusUpdate(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;Landroid/os/Message;)V
    .locals 10
    .param p1, "notify"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;
    .param p2, "msg"    # Landroid/os/Message;

    .line 255
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;

    .line 256
    .local v0, "subscribeStatus":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->handle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 257
    .local v1, "userAgent":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    .line 258
    .local v2, "phoneId":I
    if-eqz v1, :cond_0

    .line 259
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    .line 261
    :cond_0
    new-instance v9, Lcom/sec/internal/ims/presence/PresenceResponse;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->isSuccess()Z

    move-result v4

    .line 262
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->sipErrorCode()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->sipErrorPhrase()Ljava/lang/String;

    move-result-object v6

    .line 263
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->minExpires()J

    move-result-wide v7

    long-to-int v7, v7

    move-object v3, v9

    move v8, v2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/presence/PresenceResponse;-><init>(ZILjava/lang/String;II)V

    .line 265
    .local v3, "pr":Lcom/sec/internal/ims/presence/PresenceResponse;
    sget-object v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleSubscribeStatusUpdate: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 267
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/PresenceSubscribeStatus;->subscriptionId()Ljava/lang/String;

    move-result-object v4

    .line 268
    .local v4, "subscriptionId":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 269
    .local v5, "onComplete":Landroid/os/Message;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    invoke-virtual {v6, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    if-eqz v5, :cond_1

    .line 271
    const/4 v6, 0x0

    invoke-static {v5, v3, v6}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 272
    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 274
    :cond_1
    sget-object v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v7, "handleSubscribeStatusUpdate: no call back"

    invoke-static {v6, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 276
    :goto_0
    return-void
.end method

.method private publish(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;I)V
    .locals 4
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "presenceInfo"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p3, "onComplete"    # Landroid/os/Message;
    .param p4, "phoneId"    # I

    .line 110
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "presence publish:"

    invoke-static {v0, p4, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 112
    const-string/jumbo v0, "presence"

    invoke-direct {p0, v0, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 113
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 114
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "publish: UserAgent not found."

    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 115
    return-void

    .line 118
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "presence publish: handle = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 119
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceServiceHandles:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 120
    invoke-static {p4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 122
    const/16 v1, 0x65

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 123
    .local v1, "message":Landroid/os/Message;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v2, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    invoke-virtual {v0, p2, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->requestPublish(Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V

    .line 125
    return-void
.end method

.method private subscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;)V
    .locals 2
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p3, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "isAnonymousFetch"    # Z
    .param p5, "onComplete"    # Landroid/os/Message;

    .line 530
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribe(Constants.PresenceModuleType presenceType, Constants.ListType listType, Uri uri, boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    return-void
.end method

.method private subscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V
    .locals 8
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "subscriptionId"    # Ljava/lang/String;
    .param p6, "phoneId"    # I

    .line 498
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribe(Constants.PresenceModuleType presenceType, Uri uri, boolean isAnonymousFetch, Message onComplete, String subscriptionId) + , phoneid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p6, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 502
    const-string/jumbo v0, "presence"

    invoke-direct {p0, v0, p6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 503
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 504
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "subscribe: UserAgent not found."

    invoke-static {v1, p6, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 505
    return-void

    .line 508
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "subscribe: subscription id ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p6, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 509
    const/16 v1, 0x66

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 510
    .local v1, "message":Landroid/os/Message;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v2, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    invoke-virtual {v2, p5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    invoke-virtual {v2, p4, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    move-object v4, p2

    move v5, p3

    move-object v6, p5

    move-object v7, v1

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->requestSubscribe(ILcom/sec/ims/util/ImsUri;ZLjava/lang/String;Landroid/os/Message;)V

    .line 515
    return-void
.end method

.method private subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
    .locals 2
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p3, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p4, "isAnonymousFetch"    # Z
    .param p5, "onComplete"    # Landroid/os/Message;

    .line 446
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeList(Constants.PresenceModuleType presenceType, Constants.ListType listType, Constants.SubscribeEventType eventType, boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    return-void
.end method

.method private subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
    .locals 2
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "onComplete"    # Landroid/os/Message;

    .line 425
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeList(Constants.PresenceModuleType presenceType, Constants.SubscribeEventType eventType, boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    return-void
.end method

.method private subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V
    .locals 14
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p3, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p4, "isAnonymousFetch"    # Z
    .param p5, "onComplete"    # Landroid/os/Message;
    .param p6, "subscriptionId"    # Ljava/lang/String;
    .param p7, "isGzipEnabled"    # Z
    .param p8, "expiry"    # I
    .param p9, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/ims/presence/Constants$PresenceModuleType;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/presence/Constants$SubscribeEventType;",
            "Z",
            "Landroid/os/Message;",
            "Ljava/lang/String;",
            "ZII)V"
        }
    .end annotation

    .line 467
    .local p2, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object v0, p0

    move-object/from16 v1, p5

    move-object/from16 v10, p6

    move/from16 v11, p9

    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "subscribeList(Constants.PresenceModuleType presenceType, List<Uri> uris, Constants.SubscribeEventType eventType, boolean isAnonymousFetch, Message onComplete, String subscriptionId)"

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 471
    const-string/jumbo v2, "presence"

    invoke-direct {p0, v2, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(Ljava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v12

    .line 472
    .local v12, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v12, :cond_0

    .line 473
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "subscribeList: UserAgent not found"

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 474
    return-void

    .line 477
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "subscribeList: subscription id ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 478
    const/16 v2, 0x66

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v13

    .line 479
    .local v13, "message":Landroid/os/Message;
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v2, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mSubscriptionIdToCallbackMessage:Ljava/util/HashMap;

    invoke-virtual {v2, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mCallbackMessageToSubscriptionId:Ljava/util/HashMap;

    invoke-virtual {v2, v1, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    move-object/from16 v4, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move-object v9, v13

    invoke-virtual/range {v2 .. v9}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->requestSubscribeList(ILjava/util/List;ZLjava/lang/String;ZILandroid/os/Message;)V

    .line 484
    return-void
.end method

.method private unsubscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/util/ImsUri;I)V
    .locals 0
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "phoneId"    # I

    .line 560
    return-void
.end method

.method private unsubscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 0
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p3, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 552
    return-void
.end method

.method private unsubscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 0
    .param p1, "presenceType"    # Lcom/sec/ims/presence/Constants$PresenceModuleType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 542
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 141
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 151
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage(), EVENT_PRESENCE_NOTIFY."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handleNotify(Landroid/os/Message;)V

    .line 153
    goto :goto_0

    .line 147
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage(), EVENT_PRESENCE_SUBSCRIBE_RESPONSE."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handleSubscribeResponse(Landroid/os/Message;)V

    .line 149
    goto :goto_0

    .line 143
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleMessage(), EVENT_PRESENCE_PUBLISH_RESPONSE."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->handlePublishResponse(Landroid/os/Message;)V

    .line 145
    nop

    .line 157
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public init()V
    .locals 3

    .line 95
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;->init()V

    .line 96
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v1, 0x67

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerPresenceEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mRequestCallbackMessages:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 99
    return-void
.end method

.method public publish(Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;I)V
    .locals 2
    .param p1, "presenceInfo"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "onComplete"    # Landroid/os/Message;
    .param p3, "phoneId"    # I

    .line 103
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "presence publish:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    sget-object v0, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->publish(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;I)V

    .line 106
    return-void
.end method

.method public registerForPresenceInfo(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 404
    new-instance v0, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceInfoRegistrant:Lcom/sec/internal/ims/util/Registrant;

    .line 405
    return-void
.end method

.method public registerForPublishFailure(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 409
    new-instance v0, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPublishResponseRegistrant:Lcom/sec/internal/ims/util/Registrant;

    .line 410
    return-void
.end method

.method public registerForWatcherInfo(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 0
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 400
    return-void
.end method

.method public subscribe(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;)V
    .locals 8
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "onComplete"    # Landroid/os/Message;

    .line 520
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribe(Constants.ListType listType, Uri uri, boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    sget-object v3, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->subscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;)V

    .line 525
    return-void
.end method

.method public subscribe(Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V
    .locals 9
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "isAnonymousFetch"    # Z
    .param p3, "onComplete"    # Landroid/os/Message;
    .param p4, "subscriptionId"    # Ljava/lang/String;
    .param p5, "phoneId"    # I

    .line 489
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribe(Uri uri, boolean isAnonymousFetch, Message onComplete, String subscriptionId)"

    invoke-static {v0, p5, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 492
    sget-object v3, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->subscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V

    .line 494
    return-void
.end method

.method public subscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
    .locals 8
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "onComplete"    # Landroid/os/Message;

    .line 435
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeList(Constants.ListType listType, Constants.SubscribeEventType eventType, boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    sget-object v3, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V

    .line 440
    return-void
.end method

.method public subscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
    .locals 2
    .param p1, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p2, "isAnonymousFetch"    # Z
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 415
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeList(Constants.SubscribeEventType eventType,boolean isAnonymousFetch, Message onComplete)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    sget-object v0, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V

    .line 420
    return-void
.end method

.method public subscribeList(Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V
    .locals 12
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p3, "isAnonymousFetch"    # Z
    .param p4, "onComplete"    # Landroid/os/Message;
    .param p5, "subscriptionId"    # Ljava/lang/String;
    .param p6, "isGzipEnabled"    # Z
    .param p7, "expiry"    # I
    .param p8, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/presence/Constants$SubscribeEventType;",
            "Z",
            "Landroid/os/Message;",
            "Ljava/lang/String;",
            "ZII)V"
        }
    .end annotation

    .line 456
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "subscribeList(List<Uri> uris, Constants.SubscribeEventType eventType, boolean isAnonymousFetch, Message onComplete, String subscriptionId)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    sget-object v3, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    invoke-direct/range {v2 .. v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->subscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V

    .line 461
    return-void
.end method

.method public unpublish(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 564
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "presence unpublish:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 566
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceServiceHandles:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 568
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_0

    .line 569
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unpublish: UserAgent not found. UserAgent already was de-registerd"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 570
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mPresenceServiceHandles:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 571
    return-void

    .line 573
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "presence unpublish: handle = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getHandle()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 577
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->requestUnpublish()V

    .line 578
    return-void
.end method

.method public unsubscribe(Lcom/sec/ims/util/ImsUri;I)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 556
    sget-object v0, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->unsubscribe(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/util/ImsUri;I)V

    .line 557
    return-void
.end method

.method public unsubscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 1
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 547
    sget-object v0, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->unsubscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 548
    return-void
.end method

.method public unsubscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 1
    .param p1, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 537
    sget-object v0, Lcom/sec/ims/presence/Constants$PresenceModuleType;->TYPE_PRESENCE:Lcom/sec/ims/presence/Constants$PresenceModuleType;

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->unsubscribeList(Lcom/sec/ims/presence/Constants$PresenceModuleType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 538
    return-void
.end method

.method public updateServiceVersion(ILjava/util/HashMap;)V
    .locals 5
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 582
    .local p2, "svMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "presence updateServiceVersion:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 584
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 586
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->updateServiceVersion(ILjava/util/HashMap;)V

    .line 587
    return-void
.end method
