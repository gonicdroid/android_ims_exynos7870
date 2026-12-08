.class Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;
.super Landroid/content/BroadcastReceiver;
.source "GeolocationController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    .line 627
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 630
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 631
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received Intent : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "GeolocationCon"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    const/4 v1, 0x0

    const-string/jumbo v4, "phoneId"

    invoke-virtual {p2, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 633
    .local v4, "phoneId":I
    const-string v5, "com.sec.epdg.EPDG_SSID_CHANGED"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 634
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 635
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$700(Lcom/sec/internal/ims/imsservice/GeolocationController;)Landroid/content/Context;

    move-result-object v5

    const-string/jumbo v6, "vowifi_need_location_menu"

    invoke-static {v5, v4, v6, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v1

    .line 636
    .local v1, "vowifiNeedLocationMenu":Z
    if-eqz v1, :cond_0

    .line 637
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$800(Lcom/sec/internal/ims/imsservice/GeolocationController;)[I

    move-result-object v2

    aget v2, v2, v4

    if-eqz v2, :cond_0

    .line 640
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$902(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/gls/LocationInfo;)Lcom/sec/internal/ims/gls/LocationInfo;

    .line 643
    .end local v1    # "vowifiNeedLocationMenu":Z
    :cond_0
    goto/16 :goto_0

    :cond_1
    const-string v2, "com.sec.internal.ims.imsservice.periodic_lu"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 644
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v4, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendMessage(Landroid/os/Message;)Z

    .line 645
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1000(Lcom/sec/internal/ims/imsservice/GeolocationController;I)V

    goto :goto_0

    .line 646
    :cond_2
    const-string v1, "android.location.PROVIDERS_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 647
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 648
    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1100(Lcom/sec/internal/ims/imsservice/GeolocationController;)Landroid/location/LocationManager;

    move-result-object v1

    sget-object v2, Landroid/os/UserHandle;->SEM_CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->isLocationEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v1

    .line 649
    .local v1, "isLocationEnabled":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "prev loc : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v5, v5, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1200(Lcom/sec/internal/ims/imsservice/GeolocationController;)Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", cur loc : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1200(Lcom/sec/internal/ims/imsservice/GeolocationController;)Z

    move-result v2

    if-eq v2, v1, :cond_3

    .line 651
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "update restore to "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1202(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z

    .line 653
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;->this$1:Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$1302(Lcom/sec/internal/ims/imsservice/GeolocationController;Z)Z

    .line 656
    .end local v1    # "isLocationEnabled":Z
    :cond_3
    :goto_0
    return-void
.end method
