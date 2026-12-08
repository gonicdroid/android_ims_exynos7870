.class Lcom/sec/internal/ims/presence/PresenceModule$5;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/presence/PresenceModule;->processRegistered(Lcom/sec/ims/ImsRegistration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceModule;

.field final synthetic val$regiInfo:Lcom/sec/ims/ImsRegistration;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 534
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 537
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 538
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/presence/PresenceModule;->access$200(Lcom/sec/internal/ims/presence/PresenceModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 539
    .local v1, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    iget-object v2, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    iput-object v2, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 540
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "processRegistered: mno = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceModule"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 542
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->readConfig(I)V

    .line 544
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    iput-object v2, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    .line 545
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 546
    .local v2, "profile":Lcom/sec/ims/settings/ImsProfile;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processRegistered: profile "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 555
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v4

    .line 556
    .local v4, "impus":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/NameAddr;>;"
    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 557
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 558
    .local v3, "impu":Lcom/sec/ims/util/ImsUri;
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v7, v3, v8}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v7

    iput-object v7, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 560
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    const-string/jumbo v7, "use_sipuri_for_urigenerator"

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 561
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/NameAddr;

    .line 562
    .local v7, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v8

    sget-object v9, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v8, v9, :cond_0

    .line 563
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v8

    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v8, v9, v10}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v8

    iput-object v8, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 564
    goto :goto_1

    .line 566
    .end local v7    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_0
    goto :goto_0

    .line 568
    .end local v3    # "impu":Lcom/sec/ims/util/ImsUri;
    :cond_1
    :goto_1
    goto :goto_2

    .line 569
    :cond_2
    const-string/jumbo v6, "processRegistered: impus is empty !!!"

    invoke-static {v3, v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 579
    :goto_2
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    const-string v6, "check_presence_rules"

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 580
    if-eqz v4, :cond_3

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 581
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 583
    .local v3, "uriString":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule$5;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iget-object v5, v5, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->sanityCheckPresenceRules(Ljava/lang/String;)V

    .line 586
    .end local v3    # "uriString":Ljava/lang/String;
    :cond_3
    return-void
.end method
