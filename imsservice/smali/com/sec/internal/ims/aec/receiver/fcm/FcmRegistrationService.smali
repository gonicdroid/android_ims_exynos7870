.class public Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;
.super Landroid/app/IntentService;
.source "FcmRegistrationService.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static mSenderId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->LOG_TAG:Ljava/lang/String;

    .line 14
    const-string v0, ""

    sput-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 17
    sget-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->LOG_TAG:Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    .line 18
    return-void
.end method

.method private notifyTokenNotReady(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "error"    # Ljava/lang/String;

    .line 44
    sget-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyTokenNotReady: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.imsservice.aec.action.READY_PUSH_TOKEN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 46
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "token"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 47
    const-string v1, "error"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 48
    const-string/jumbo v1, "senderid"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 49
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->sendBroadcast(Landroid/content/Intent;)V

    .line 50
    return-void
.end method

.method private notifyTokenReady(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyTokenReady: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.imsservice.aec.action.READY_PUSH_TOKEN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 55
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "token"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 56
    const-string v1, "error"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    const-string/jumbo v1, "senderid"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 58
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->sendBroadcast(Landroid/content/Intent;)V

    .line 59
    return-void
.end method


# virtual methods
.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 22
    const-string/jumbo v0, "senderid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 23
    .local v0, "senderId":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 24
    sput-object v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    .line 28
    :cond_0
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->LOG_TAG:Ljava/lang/String;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :try_start_1
    sget-object v2, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 30
    invoke-static {}, Lcom/google/firebase/iid/FirebaseInstanceId;->getInstance()Lcom/google/firebase/iid/FirebaseInstanceId;

    move-result-object v2

    .line 31
    .local v2, "instanceID":Lcom/google/firebase/iid/FirebaseInstanceId;
    sget-object v3, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    const-string v4, "FCM"

    invoke-virtual {v2, v3, v4}, Lcom/google/firebase/iid/FirebaseInstanceId;->getToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 33
    .local v3, "token":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 34
    sget-object v4, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->notifyTokenReady(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .end local v2    # "instanceID":Lcom/google/firebase/iid/FirebaseInstanceId;
    .end local v3    # "token":Ljava/lang/String;
    :cond_1
    monitor-exit v1

    .line 40
    goto :goto_0

    .line 37
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "senderId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;
    .end local p1    # "intent":Landroid/content/Intent;
    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 38
    .restart local v0    # "senderId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;
    .restart local p1    # "intent":Landroid/content/Intent;
    :catch_0
    move-exception v1

    .line 39
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->mSenderId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;->notifyTokenNotReady(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method
