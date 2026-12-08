.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec$1;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationGovernorMdec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;

    .line 256
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received UpsmEvent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " extra: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 259
    const-string v1, "RegiGvnMdec"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;)V

    .line 262
    return-void
.end method
