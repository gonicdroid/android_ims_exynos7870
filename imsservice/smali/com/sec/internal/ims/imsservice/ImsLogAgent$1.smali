.class Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;
.super Landroid/content/BroadcastReceiver;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;->onCreate()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ImsLogAgent;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ImsLogAgent;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    .line 627
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 630
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "com.samsung.intent.action.BIG_DATA_INFO"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :sswitch_1
    const-string v1, "com.sec.imsservice.ACTION_DAILY_REPORT_EXPIRED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :sswitch_2
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_3
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_2

    .line 649
    :cond_1
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->access$200(I)V

    goto :goto_2

    .line 645
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendJanskyLoginReport()V

    .line 646
    goto :goto_2

    .line 641
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->access$100(Lcom/sec/internal/ims/imsservice/ImsLogAgent;)V

    .line 642
    goto :goto_2

    .line 633
    :cond_4
    const-string/jumbo v0, "simslot"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 634
    .local v0, "phoneId":I
    const-string v1, "feature"

    invoke-virtual {p2, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 635
    .local v1, "bigDataFeature":I
    const-string v2, "bigdata_info"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 637
    .local v2, "bigDataInfo":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;->this$0:Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    invoke-static {v3, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->access$000(Lcom/sec/internal/ims/imsservice/ImsLogAgent;IILjava/lang/String;)V

    .line 638
    nop

    .line 652
    .end local v0    # "phoneId":I
    .end local v1    # "bigDataFeature":I
    .end local v2    # "bigDataInfo":Ljava/lang/String;
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x66ddc5b9 -> :sswitch_3
        -0x489d39fc -> :sswitch_2
        0x40c5394b -> :sswitch_1
        0x6f6b3bfd -> :sswitch_0
    .end sparse-switch
.end method
