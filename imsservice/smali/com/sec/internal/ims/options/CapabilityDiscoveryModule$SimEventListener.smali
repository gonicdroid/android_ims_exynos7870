.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;
.super Lcom/sec/internal/ims/imsservice/ISimEventListener;
.source "CapabilityDiscoveryModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0

    .line 3823
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ISimEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;

    .line 3823
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    return-void
.end method


# virtual methods
.method public onReady(IZ)V
    .locals 10
    .param p1, "phoneId"    # I
    .param p2, "absent"    # Z

    .line 3830
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 3831
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 3832
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    const-string v2, ""

    if-nez v0, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 3834
    .local v3, "imsi":Ljava/lang/String;
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v4, v4, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const/4 v5, 0x0

    const-string v6, "capdiscovery"

    invoke-virtual {v4, v6, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 3836
    .local v4, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 3837
    .local v6, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v7, "imsi"

    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3839
    .local v2, "spImsi":Ljava/lang/String;
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    const-string v9, "CapabilityDiscModule"

    if-nez v8, :cond_2

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v8, :cond_2

    .line 3840
    const-string v8, "imsi changed"

    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3841
    iget-object v8, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache()V

    .line 3842
    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 3845
    :cond_2
    const-string v7, "SimEventListener,onReady,EVT_SYNC_CONTACT"

    invoke-static {v9, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3846
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3848
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)I

    .line 3849
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_3

    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)I

    .line 3851
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v5

    if-eq v5, p1, :cond_4

    .line 3852
    const-string v5, "SimEventListener : contact sync of opposite sim is blocked."

    invoke-static {v9, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3853
    return-void

    .line 3856
    :cond_4
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/16 v7, 0xa

    invoke-virtual {v5, v7, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    const-wide/16 v8, 0xbb8

    invoke-virtual {v5, v7, v8, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 3857
    return-void
.end method
