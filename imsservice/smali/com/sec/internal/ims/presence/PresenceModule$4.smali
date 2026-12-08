.class Lcom/sec/internal/ims/presence/PresenceModule$4;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/presence/PresenceModule;->processConfigured(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceModule;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 458
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iput p2, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 462
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    sget-object v2, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->RCS:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 463
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 464
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    const-string v1, "PresenceModule"

    if-eqz v0, :cond_2

    const-string/jumbo v2, "presence"

    invoke-virtual {v0, v2}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 468
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/presence/PresenceModule;->access$200(Lcom/sec/internal/ims/presence/PresenceModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 469
    .local v2, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    iget-object v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 470
    iget v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onConfigured: mno = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 471
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iget v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->readConfig(I)V

    .line 473
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iget v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    invoke-static {v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->access$300(Lcom/sec/internal/ims/presence/PresenceModule;I)V

    .line 475
    const-string v3, "need_presence_xml_upload"

    invoke-virtual {v0, v3}, Lcom/sec/ims/settings/ImsProfile;->getAsBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 476
    .local v3, "needPresenceUpload":Z
    if-eqz v3, :cond_1

    .line 477
    iget v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "processConfigured: needPresenceUpload = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 478
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/presence/PresenceModule;->access$400(Lcom/sec/internal/ims/presence/PresenceModule;)Landroid/os/Handler;

    move-result-object v1

    new-instance v4, Lcom/sec/internal/ims/presence/PresenceModule$4$1;

    invoke-direct {v4, p0, v2}, Lcom/sec/internal/ims/presence/PresenceModule$4$1;-><init>(Lcom/sec/internal/ims/presence/PresenceModule$4;Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 487
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iget v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    invoke-static {v1, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->access$500(Lcom/sec/internal/ims/presence/PresenceModule;I)V

    .line 488
    return-void

    .line 465
    .end local v2    # "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    .end local v3    # "needPresenceUpload":Z
    :cond_2
    :goto_0
    iget v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$4;->val$phoneId:I

    const-string/jumbo v3, "processConfigured: no Presence support."

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 466
    return-void
.end method
