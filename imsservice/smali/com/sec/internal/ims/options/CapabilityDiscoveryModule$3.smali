.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processConfigured(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 467
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)I

    .line 471
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)I

    .line 473
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v0, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v0

    const-string v2, "CapabilityDiscModule"

    if-nez v0, :cond_1

    .line 474
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    const-string v1, "omit not data sim onConfigured!"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 475
    return-void

    .line 477
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    new-instance v4, Lcom/sec/internal/ims/options/CapabilityConfig;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v5, v5, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/options/CapabilityConfig;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 478
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v0, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    .line 480
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->isReady()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->isDisableInitialScan()Z

    move-result v0

    if-nez v0, :cond_3

    .line 481
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    const-string v3, "onConfigured: start ContactCache"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 482
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v0, v3}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 483
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    const-string v3, "onConfigured: ignore to start ContactCache because of opposite sim"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 485
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 486
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    .line 491
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 492
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v3, v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v0

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/options/Capabilities;

    .line 494
    .local v0, "ownCap":Lcom/sec/ims/options/Capabilities;
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 495
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 496
    .end local v0    # "ownCap":Lcom/sec/ims/options/Capabilities;
    goto :goto_1

    .line 497
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v3, v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 500
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getRcsProfile()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_5
    const-string v2, ""

    :goto_2
    invoke-static {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$802(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;)Ljava/lang/String;

    .line 502
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-static {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/16 v2, 0x9

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v1, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/16 v2, 0x34

    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;->val$phoneId:I

    invoke-virtual {v0, v2, v3, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 506
    return-void
.end method
