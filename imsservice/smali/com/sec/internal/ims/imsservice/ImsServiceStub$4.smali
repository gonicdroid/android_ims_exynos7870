.class Lcom/sec/internal/ims/imsservice/ImsServiceStub$4;
.super Landroid/content/BroadcastReceiver;
.source "ImsServiceStub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ImsServiceStub;->registerSmkTimerReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 312
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$4;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 315
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 316
    .local v0, "packageStatus":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$100()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "intent_received : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    const-string v1, "com.samsung.ims.smk.smk_timer_start"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 318
    const-wide/32 v1, 0x240c8400

    invoke-static {p1, v1, v2}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->startSmkAlramTimer(Landroid/content/Context;J)V

    goto :goto_0

    .line 319
    :cond_0
    const-string v1, "com.samsung.ims.smk.retry_interval"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 320
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/DeviceConfigManager;->cancelSmkAlarmTimer(Landroid/content/Context;)V

    .line 321
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$4;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$500(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)V

    .line 323
    :cond_1
    :goto_0
    return-void
.end method
