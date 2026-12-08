.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$11;
.super Landroid/content/BroadcastReceiver;
.source "RegistrationManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 8518
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$11;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 8521
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.intent.action.UPDATE_IMS_REGISTRATION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8522
    nop

    .line 8523
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 8522
    const-string/jumbo v1, "phoneId"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 8524
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$11;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v2, 0x327

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(II)V

    .line 8526
    .end local v0    # "phoneId":I
    :cond_0
    return-void
.end method
