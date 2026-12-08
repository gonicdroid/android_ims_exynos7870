.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/ICapabilityEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CapabilityEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0

    .line 3693
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;

    .line 3693
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    return-void
.end method


# virtual methods
.method public onCapabilityAndAvailabilityPublished(II)V
    .locals 1
    .param p1, "errorCode"    # I
    .param p2, "phoneId"    # I

    .line 3760
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;II)V

    .line 3761
    return-void
.end method

.method public onCapabilityUpdate(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;I)V
    .locals 5
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p5, "pidf"    # Ljava/lang/String;
    .param p6, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Lcom/sec/internal/ims/options/CapExResult;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 3697
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 3698
    .local v0, "b":Landroid/os/Bundle;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v2, "URIS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 3699
    const-string v1, "PIDF"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3700
    const-string v1, "FEATURES"

    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 3701
    const-string v1, "PHONEID"

    invoke-virtual {v0, v1, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3702
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/CapExResult;->ordinal()I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, -0x1

    invoke-virtual {v1, v3, v2, v4, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 3703
    return-void
.end method

.method public onCapabilityUpdate(Ljava/util/List;Lcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;Lcom/sec/internal/ims/options/OptionsEvent;)V
    .locals 10
    .param p2, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p3, "pidf"    # Ljava/lang/String;
    .param p4, "event"    # Lcom/sec/internal/ims/options/OptionsEvent;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/options/CapExResult;",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/options/OptionsEvent;",
            ")V"
        }
    .end annotation

    .line 3708
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 3709
    .local v0, "paidList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getPAssertedIdSet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 3710
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 3711
    .local v1, "b":Landroid/os/Bundle;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v3, "URIS"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 3712
    const-string v2, "PIDF"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3713
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getFeatures()J

    move-result-wide v2

    const-string v4, "FEATURES"

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 3714
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getLastSeen()I

    move-result v2

    const-string v3, "LASTSEEN"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3715
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getPhoneId()I

    move-result v2

    const-string v3, "PHONEID"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3716
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getExtFeature()Ljava/lang/String;

    move-result-object v2

    const-string v3, "EXTFEATURE"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3717
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getIsTokenUsed()Z

    move-result v2

    const-string v3, "ISTOKENUSED"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3718
    const-string v2, "PAID"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 3719
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {p2}, Lcom/sec/internal/ims/options/CapExResult;->ordinal()I

    move-result v3

    const/4 v4, 0x4

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v3, v5, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 3720
    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->isResponse()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getTxId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 3721
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getFeatures()J

    move-result-wide v5

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getTxId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getPhoneId()I

    move-result v8

    invoke-virtual {p4}, Lcom/sec/internal/ims/options/OptionsEvent;->getExtFeature()Ljava/lang/String;

    move-result-object v9

    move-object v4, p1

    invoke-static/range {v3 .. v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/List;JLjava/lang/String;ILjava/lang/String;)V

    .line 3723
    :cond_0
    return-void
.end method

.method public onMediaReady(ZZI)V
    .locals 3
    .param p1, "ready"    # Z
    .param p2, "isPresence"    # Z
    .param p3, "phoneId"    # I

    .line 3727
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMediaReady: ready "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isPresence "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3729
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v0

    if-eq v0, p2, :cond_0

    .line 3730
    return-void

    .line 3732
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p3}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3733
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 3735
    :cond_1
    return-void
.end method

.method public onPollingRequested(ZI)V
    .locals 2
    .param p1, "success"    # Z
    .param p2, "phoneId"    # I

    .line 3739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPollingRequested: success "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3745
    if-eqz p1, :cond_0

    .line 3750
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p2}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3751
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$4000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    goto :goto_0

    .line 3754
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    .line 3756
    :cond_1
    :goto_0
    return-void
.end method
