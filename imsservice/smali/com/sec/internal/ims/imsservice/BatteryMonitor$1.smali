.class Lcom/sec/internal/ims/imsservice/BatteryMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "BatteryMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/BatteryMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/BatteryMonitor;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/BatteryMonitor;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor$1;->this$0:Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 29
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 30
    .local v0, "rawlevel":I
    const/16 v1, 0x64

    const-string/jumbo v2, "scale"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 32
    .local v1, "scale":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor$1;->this$0:Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    mul-int/lit8 v3, v0, 0x64

    div-int/2addr v3, v1

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->access$002(Lcom/sec/internal/ims/imsservice/BatteryMonitor;I)I

    .line 33
    return-void
.end method
