.class Lcom/sec/internal/ims/im/ImModule$2;
.super Landroid/content/BroadcastReceiver;
.source "ImModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/ImModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/im/ImModule;

    .line 6625
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImModule$2;->this$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 6628
    invoke-static {}, Lcom/sec/internal/ims/im/ImModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received UpsmEvent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6629
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " extra: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6628
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6630
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$2;->this$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImModule;->access$300(Lcom/sec/internal/ims/im/ImModule;)V

    .line 6631
    return-void
.end method
