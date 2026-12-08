.class public Lcom/sec/internal/ims/aec/AECModule;
.super Landroid/os/Handler;
.source "AECModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;
    }
.end annotation


# static fields
.field private static final CONFIGMDMNTYPE:Ljava/lang/String; = "CscFeature_IMS_ConfigMdmnType"

.field private static final PROPERTY_ICC_TYPE:Ljava/lang/String; = "ril.ICC_TYPE"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mSPSettings:Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;

.field private mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 5
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 58
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 42
    const-class v0, Lcom/sec/internal/ims/aec/AECModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    .line 48
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    aput-object v1, v0, v2

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 60
    iput-object p2, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    .line 61
    new-instance v0, Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mSPSettings:Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;

    .line 62
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    .line 63
    new-instance v0, Lcom/sec/internal/ims/aec/receiver/SmsPushMessageReceiver;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/aec/receiver/SmsPushMessageReceiver;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    .line 64
    .local v0, "smsReceiver":Lcom/sec/internal/ims/aec/receiver/SmsPushMessageReceiver;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/receiver/SmsPushMessageReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 65
    new-instance v1, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;-><init>(Lcom/sec/internal/ims/aec/AECModule;)V

    .line 66
    .local v1, "intentReceiver":Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECModule$IntentReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 67
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/aec/AECModule;IIJ)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECModule;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # J

    .line 41
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/aec/AECModule;->sendMessage(IIJ)V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/aec/AECModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECModule;

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/aec/AECModule;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECModule;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/aec/AECModule;->onPushTokenReady(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/aec/AECModule;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECModule;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/aec/AECModule;->onPushTokenNotReady(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/aec/AECModule;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/AECModule;
    .param p1, "x1"    # Ljava/util/Map;

    .line 41
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->onPushMsgReceived(Ljava/util/Map;)V

    return-void
.end method

.method private handleEntitlementCompletedSMSoIP(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 226
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    const/4 v1, 0x0

    const-string/jumbo v2, "version"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 227
    .local v0, "version":I
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    const-string/jumbo v3, "smsoipEntitlementstatus"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 228
    .local v1, "status":I
    if-lez v0, :cond_0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 229
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v3, p1, Landroid/os/Message;->arg1:I

    const-string v4, "handleEntitlementCompletedSMSoIP: on"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 231
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v3, p1, Landroid/os/Message;->arg1:I

    const-string v4, "handleEntitlementCompletedSMSoIP: off"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 233
    :goto_0
    return-void
.end method

.method private handleEntitlementCompletedVoLTE(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 182
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    const/4 v1, 0x0

    const-string/jumbo v2, "volteAutoOn"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 183
    .local v0, "autoOn":I
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/Bundle;

    const-string/jumbo v3, "volteEntitlementstatus"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 184
    .local v2, "status":I
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    const-string/jumbo v4, "version"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 186
    .local v3, "version":I
    const/4 v4, 0x1

    if-lez v3, :cond_2

    if-ne v2, v4, :cond_2

    .line 187
    if-ne v0, v4, :cond_0

    .line 188
    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v5, p1, Landroid/os/Message;->arg1:I

    const-string v6, "handleEntitlementCompletedVoLTE: auto on"

    invoke-static {v4, v6, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 189
    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-static {v4, v1, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    goto :goto_0

    .line 191
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 192
    .local v4, "callType":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    .line 193
    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v6, p1, Landroid/os/Message;->arg1:I

    const-string v7, "handleEntitlementCompletedVoLTE: default on"

    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 194
    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v1, v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    goto :goto_0

    .line 196
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleEntitlementCompletedVoLTE: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, p1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 197
    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 201
    .end local v4    # "callType":I
    :goto_0
    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-static {v4, v1}, Lcom/sec/internal/ims/config/ImsUtil;->setUtForceDisable(IZ)V

    .line 202
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_3

    .line 203
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/AECModule;->sendTryRegister(I)V

    goto :goto_1

    .line 206
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v5, p1, Landroid/os/Message;->arg1:I

    const-string v6, "handleEntitlementCompletedVoLTE: off"

    invoke-static {v1, v6, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 207
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->setUtForceDisable(IZ)V

    .line 208
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_3

    .line 209
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/AECModule;->sendDeRegister(I)V

    .line 212
    :cond_3
    :goto_1
    return-void
.end method

.method private handleEntitlementCompletedVoWIFI(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 215
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.imsservice.aec.action.COMPLETED_ENTITLEMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 216
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    .line 217
    .local v1, "bundle":Landroid/os/Bundle;
    const-string/jumbo v2, "phoneId"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 218
    const-string/jumbo v2, "version"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 219
    const-string/jumbo v2, "vowifiAutoOn"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 220
    const-string/jumbo v2, "vowifiActivationMode"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 221
    const-string v2, "lastUserAction"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 222
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 223
    return-void
.end method

.method private initWorkflow(ILjava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "imsi"    # Ljava/lang/String;
    .param p3, "mnoName"    # Ljava/lang/String;

    .line 359
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 360
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_0

    .line 361
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initWorkflow: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 362
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mSPSettings:Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;->getSettingMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->initWorkflow(Ljava/lang/String;Ljava/util/Map;)V

    .line 363
    const/4 v1, 0x3

    const-wide/16 v2, 0x0

    invoke-direct {p0, v1, p1, v2, v3}, Lcom/sec/internal/ims/aec/AECModule;->sendMessage(IIJ)V

    goto :goto_0

    .line 365
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "initWorkflow: no workflow"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 367
    :goto_0
    return-void
.end method

.method private isDisabledEntitlement(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 323
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    .line 324
    const-string v1, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, p1, v1}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 323
    const-string v1, "disable_orange"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private msgToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # I

    .line 509
    packed-switch p1, :pswitch_data_0

    .line 535
    const-string v0, "UNKNOWN"

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 526
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_0
    const-string v0, "WEB_SHEET_RESULT"

    .line 527
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 520
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_1
    const-string v0, "CONNECTIVITY_CHANGE"

    .line 521
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 523
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_2
    const-string v0, "SMS_RECEIVED"

    .line 524
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 517
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_3
    const-string v0, "ENTITLEMENT_STOP"

    .line 518
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 514
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_4
    const-string v0, "ENTITLEMENT_COMPLETE"

    .line 515
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 511
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_5
    const-string v0, "ENTITLEMENT_START"

    .line 512
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 532
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_6
    const-string v0, "SIM_REMOVED"

    .line 533
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 529
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_7
    const-string v0, "SIM_LOADED"

    .line 530
    .restart local v0    # "ret":Ljava/lang/String;
    nop

    .line 537
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method private onChangeConnectivity()V
    .locals 3

    .line 236
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v0

    .line 237
    .local v0, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 238
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 239
    .local v2, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v2, :cond_0

    .line 240
    invoke-interface {v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->changeConnectivity()V

    .line 237
    .end local v2    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 243
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private onCompletedEntitlement(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 124
    if-eqz p1, :cond_3

    .line 125
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 126
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_3

    .line 127
    invoke-interface {v0}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getEntitlementForVoLte()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 128
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->handleEntitlementCompletedVoLTE(Landroid/os/Message;)V

    .line 130
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getEntitlementForVoWiFi()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 131
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->handleEntitlementCompletedVoWIFI(Landroid/os/Message;)V

    .line 133
    :cond_1
    invoke-interface {v0}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getEntitlementForSMSoIp()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 134
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->handleEntitlementCompletedSMSoIP(Landroid/os/Message;)V

    .line 136
    :cond_2
    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/aec/AECModule;->updateAkaToken(II)V

    .line 139
    .end local v0    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_3
    return-void
.end method

.method private onPushMsgReceived(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 279
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 280
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_0

    .line 281
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->pushMsgReceived(Ljava/lang/String;)V

    .line 283
    :cond_0
    return-void
.end method

.method private onPushMsgReceived(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 266
    .local p1, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "from"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 267
    .local v0, "senderId":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 268
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v1

    .line 269
    .local v1, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 270
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 271
    .local v3, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v3, :cond_0

    invoke-interface {v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 272
    invoke-interface {v3, p1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->pushMsgReceived(Ljava/util/Map;)V

    .line 269
    .end local v3    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 276
    .end local v1    # "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    .end local v2    # "i":I
    :cond_1
    return-void
.end method

.method private onPushTokenNotReady(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .line 246
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v0

    .line 247
    .local v0, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 248
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 249
    .local v2, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v2, :cond_0

    invoke-interface {v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 250
    invoke-interface {v2, p2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->pushTokenNotReady(Ljava/lang/String;)V

    .line 247
    .end local v2    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 253
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private onPushTokenReady(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "senderId"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v0

    .line 257
    .local v0, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 258
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 259
    .local v2, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v2, :cond_0

    invoke-interface {v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 260
    invoke-interface {v2, p2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->pushTokenReady(Ljava/lang/String;)V

    .line 257
    .end local v2    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 263
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private onSimLoaded(II)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "subId"    # I

    .line 370
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 371
    .local v0, "simMgr":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_2

    .line 372
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v1

    .line 373
    .local v1, "mnoName":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "ril.ICC_TYPE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    invoke-static {v2, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 374
    .local v2, "type":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onSimLoaded: subId "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", cardType "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 376
    invoke-virtual {p0, p1, v1}, Lcom/sec/internal/ims/aec/AECModule;->isEntitlementRequired(ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "2"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 377
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v3

    .line 378
    .local v3, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v3, :cond_0

    .line 379
    invoke-interface {v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->clearResource()V

    .line 380
    iget-object v4, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->clearWorkflow(I)V

    .line 382
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1, v4, v1}, Lcom/sec/internal/ims/aec/AECModule;->setWorkflow(ILjava/lang/String;Ljava/lang/String;)V

    .line 383
    .end local v3    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    goto :goto_0

    .line 384
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "onSimLoaded: do not create workflow thread"

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 386
    .end local v1    # "mnoName":Ljava/lang/String;
    .end local v2    # "type":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 387
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onSimLoaded: Sim Manager is not ready"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 389
    :goto_1
    return-void
.end method

.method private onSimRemoved(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 392
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 393
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_0

    .line 394
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onSimRemoved"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 395
    invoke-interface {v0}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->clearResource()V

    .line 396
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    aget-object v1, v1, p1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 397
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->clearWorkflow(I)V

    .line 399
    :cond_0
    return-void
.end method

.method private onStartEntitlement(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStartEntitlement: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/Message;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 116
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_0

    .line 117
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    goto :goto_0

    .line 119
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    iget v2, p1, Landroid/os/Message;->arg1:I

    const-string/jumbo v3, "onStartEntitlement: not initialized yet"

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 121
    :goto_0
    return-void
.end method

.method private onStopEntitlement(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 142
    if-eqz p1, :cond_0

    .line 143
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/aec/AECModule;->updateAkaToken(II)V

    .line 145
    :cond_0
    return-void
.end method

.method private onWebSheetResultReceived(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 459
    if-eqz p1, :cond_0

    .line 460
    const-string v0, "PhoneId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 461
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 462
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 463
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "onWebSheetResultReceived"

    invoke-static {v2, v3, v0}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 464
    invoke-interface {v1, p1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->webSheetResultReceived(Landroid/os/Bundle;)V

    .line 467
    .end local v0    # "phoneId":I
    .end local v1    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    return-void
.end method

.method private resetHttpResponse(Landroid/content/SharedPreferences;)V
    .locals 5
    .param p1, "sp"    # Landroid/content/SharedPreferences;

    .line 302
    if-eqz p1, :cond_1

    .line 303
    const-string v0, "0"

    const-string/jumbo v1, "root/response"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 304
    .local v2, "httpResponse":I
    const/16 v3, 0x190

    if-eq v2, v3, :cond_0

    const/16 v3, 0x193

    if-eq v2, v3, :cond_0

    const/16 v3, 0x1f4

    if-ne v2, v3, :cond_1

    .line 307
    :cond_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 308
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 309
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "reset the stored http response: from "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " to default"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    .end local v2    # "httpResponse":I
    .end local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_1
    return-void
.end method

.method private sendDeRegister(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 173
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 174
    .local v0, "svcStub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    if-eqz v0, :cond_0

    .line 175
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendDeRegister: entitlement failed"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 177
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/16 v2, 0x90

    invoke-virtual {v1, v2, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(II)V

    .line 179
    .end local v1    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_0
    return-void
.end method

.method private sendMessage(IIJ)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "delayMillis"    # J

    .line 316
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECModule;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 317
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 318
    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 319
    :cond_0
    invoke-virtual {p0, v0, p3, p4}, Lcom/sec/internal/ims/aec/AECModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 320
    return-void
.end method

.method private sendTryRegister(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 164
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 165
    .local v0, "svcStub":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    if-eqz v0, :cond_0

    .line 166
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendTryRegister: entitlement success"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 167
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 168
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendTryRegister(I)V

    .line 170
    .end local v1    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    :cond_0
    return-void
.end method

.method private setWorkflow(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "imsi"    # Ljava/lang/String;
    .param p3, "mnoName"    # Ljava/lang/String;

    .line 353
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setWorkflow: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0, p1, p3, p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->setWorkflow(ILjava/lang/String;Landroid/os/Handler;)V

    .line 355
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/aec/AECModule;->initWorkflow(ILjava/lang/String;Ljava/lang/String;)V

    .line 356
    return-void
.end method

.method private updateAkaToken(II)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "response"    # I

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    aget-object v0, v0, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 150
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.samsung.nsds.action.AKA_TOKEN_RETRIEVED"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 151
    .local v0, "intent":Landroid/content/Intent;
    const/16 v2, 0xc8

    const-string/jumbo v3, "request_status"

    if-ne p2, v2, :cond_0

    .line 152
    const/4 v1, 0x1

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 153
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateAkaToken: completed to update aka token"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 156
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateAkaToken: failed to update aka token"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 158
    :goto_0
    const-string v1, "com.samsung.android.geargplugin"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    const-string v2, "com.sec.imsservice.permission.RECEIVE_AKA_TOKEN"

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 161
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    return-void
.end method


# virtual methods
.method public bootCompleted()V
    .locals 6

    .line 286
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 287
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 288
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 289
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "aec_result_%s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 288
    invoke-virtual {v2, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/AECModule;->resetHttpResponse(Landroid/content/SharedPreferences;)V

    .line 287
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 292
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v1

    .line 293
    .local v1, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 294
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 295
    .local v3, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v3, :cond_1

    .line 296
    invoke-interface {v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->bootCompleted()V

    .line 293
    .end local v3    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 299
    .end local v2    # "i":I
    :cond_2
    return-void
.end method

.method public dump()V
    .locals 3

    .line 541
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getAllWorkflow()Landroid/util/SparseArray;

    move-result-object v0

    .line 543
    .local v0, "workflows":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 544
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    .line 545
    .local v2, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v2, :cond_0

    invoke-interface {v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->dump()V

    .line 543
    .end local v2    # "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 547
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method public getAkaToken(I)Ljava/lang/String;
    .locals 6
    .param p1, "phoneId"    # I

    .line 482
    const-string v0, "NotProcess"

    .line 483
    .local v0, "akaToken":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 484
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_3

    .line 485
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getAkaToken()Ljava/lang/String;

    move-result-object v0

    .line 486
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->isEntitlementOngoing()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    .line 487
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "getAkaToken: entitlement in progress"

    invoke-static {v2, v5, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 488
    const-string v0, "InProgress"

    .line 489
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    aget-object v2, v2, p1

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 490
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->setSharedAkaToken(Z)V

    goto :goto_1

    .line 491
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->isSharedAkaToken()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 500
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getAkaToken: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 501
    invoke-interface {v1, v4}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->setSharedAkaToken(Z)V

    goto :goto_1

    .line 492
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "getAkaToken: need to update aka token"

    invoke-static {v2, v5, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 493
    const-string v0, "InProgress"

    .line 494
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mNeedToUpdateAkaToken:[Ljava/util/concurrent/atomic/AtomicBoolean;

    aget-object v2, v2, p1

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 495
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->clearAkaToken()V

    .line 496
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->setSharedAkaToken(Z)V

    .line 497
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 498
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 504
    :cond_3
    :goto_1
    return-object v0
.end method

.method public getSMSoIpEntitlementStatus(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 420
    const/4 v0, 0x0

    .line 421
    .local v0, "entitlementStatus":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 422
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 423
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getSMSoIpEntitlementStatus()Z

    move-result v0

    .line 425
    :cond_0
    return v0
.end method

.method public getVoLteEntitlementStatus(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 402
    const/4 v0, 0x0

    .line 403
    .local v0, "entitlementStatus":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 404
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 405
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getVoLteEntitlementStatus()Z

    move-result v0

    .line 407
    :cond_0
    return v0
.end method

.method public getVoWiFiActivationMode(I)I
    .locals 2
    .param p1, "phoneId"    # I

    .line 429
    const/4 v0, 0x0

    .line 430
    .local v0, "activationMode":I
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 431
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 432
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getVoWiFiActivationMode()I

    move-result v0

    .line 434
    :cond_0
    return v0
.end method

.method public getVoWiFiEntitlementStatus(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 411
    const/4 v0, 0x0

    .line 412
    .local v0, "entitlementStatus":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 413
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 414
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getVoWiFiEntitlementStatus()Z

    move-result v0

    .line 416
    :cond_0
    return v0
.end method

.method public getVoWiFiPopupMessage(I)Ljava/lang/String;
    .locals 4
    .param p1, "phoneId"    # I

    .line 449
    const-string v0, ""

    .line 450
    .local v0, "msg":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v1

    .line 451
    .local v1, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v1, :cond_0

    .line 452
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getVoWiFiPopupMessage"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 453
    invoke-interface {v1}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->getVoWiFiPopupMessage()Ljava/lang/String;

    move-result-object v0

    .line 455
    :cond_0
    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 71
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/AECModule;->msgToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 96
    :pswitch_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/AECModule;->onWebSheetResultReceived(Landroid/os/Bundle;)V

    .line 97
    goto :goto_0

    .line 88
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECModule;->onChangeConnectivity()V

    .line 89
    goto :goto_0

    .line 92
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->onPushMsgReceived(Landroid/os/Message;)V

    .line 93
    goto :goto_0

    .line 84
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->onStopEntitlement(Landroid/os/Message;)V

    .line 85
    goto :goto_0

    .line 80
    :pswitch_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->onCompletedEntitlement(Landroid/os/Message;)V

    .line 81
    goto :goto_0

    .line 76
    :pswitch_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->onStartEntitlement(Landroid/os/Message;)V

    .line 77
    goto :goto_0

    .line 104
    :pswitch_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/AECModule;->onSimRemoved(I)V

    .line 105
    goto :goto_0

    .line 100
    :pswitch_7
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/aec/AECModule;->onSimLoaded(II)V

    .line 101
    nop

    .line 110
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.method public isEntitlementRequired(ILjava/lang/String;)Z
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "mnoName"    # Ljava/lang/String;

    .line 328
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/AECModule;->isDisabledEntitlement(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isEntitlementRequired: disabled by csc feature"

    invoke-static {v0, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 330
    return v1

    .line 333
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 334
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    const-string v3, "00101"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 335
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isEntitlementRequired: not support"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 336
    return v1

    .line 339
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mContext:Landroid/content/Context;

    const-string v3, "ims"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    .line 340
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isEntitlementRequired: ims disabled"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 341
    return v1

    .line 344
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mSPSettings:Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/aec/persist/ServiceProviderSettings;->getSettingMap(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    if-nez v2, :cond_3

    .line 345
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isEntitlementRequired: no service provider settings"

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 346
    return v1

    .line 349
    :cond_3
    return v3
.end method

.method public openVoWiFiWebSheet(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 438
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v0

    .line 439
    .local v0, "workflow":Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
    if-eqz v0, :cond_0

    .line 440
    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "openVoWiFiWebSheet"

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 441
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/AECModule;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 442
    .local v1, "msg":Landroid/os/Message;
    const/16 v2, 0x8

    iput v2, v1, Landroid/os/Message;->what:I

    .line 443
    iput p1, v1, Landroid/os/Message;->arg1:I

    .line 444
    new-instance v2, Landroid/os/Messenger;

    invoke-direct {v2, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;->openVoWiFiWebSheet(Landroid/os/Message;Landroid/os/Messenger;)V

    .line 446
    .end local v1    # "msg":Landroid/os/Message;
    :cond_0
    return-void
.end method

.method public triggerAutoConfigForApp(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "triggerAutoConfigForApp"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 472
    .local v0, "simMgr":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_1

    .line 473
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    .line 474
    .local v1, "mno":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->getWorkflow(I)Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 475
    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECModule;->mWorkflowFactory:Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowFactory;->clearWorkflow(I)V

    .line 477
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/aec/AECModule;->setWorkflow(ILjava/lang/String;Ljava/lang/String;)V

    .line 479
    .end local v1    # "mno":Ljava/lang/String;
    :cond_1
    return-void
.end method
