.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "TelephonyAdapterAdditionalDevice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Receiver"
.end annotation


# static fields
.field private static final ACTION_DEVICE_INFO:Ljava/lang/String; = "com.sec.rcs.config.action.ADDITIONAL_DEVICE_INFO"


# instance fields
.field private mIntentFilter:Landroid/content/IntentFilter;

.field private final mIntentFilterAction:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)V
    .locals 2

    .line 526
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 523
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 524
    const-string p1, "com.sec.rcs.config.action.ADDITIONAL_DEVICE_INFO"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilterAction:Ljava/util/List;

    .line 527
    sget-object p1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Receiver"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 529
    iget-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilterAction:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 530
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 531
    .end local v0    # "action":Ljava/lang/String;
    goto :goto_0

    .line 532
    :cond_0
    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 536
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.config.action.ADDITIONAL_DEVICE_INFO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$400(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    move-result-object v0

    instance-of v0, v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$IdleState;

    if-eqz v0, :cond_0

    .line 539
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    const-string v1, "MCC"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$002(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;

    .line 540
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    const-string v1, "MNC"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$102(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;

    .line 541
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    const-string v1, "MSISDN"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$202(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;

    .line 542
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    const-string v1, "SIPURI"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$302(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Ljava/lang/String;)Ljava/lang/String;

    .line 543
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$402(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;

    .line 546
    :cond_0
    return-void
.end method
