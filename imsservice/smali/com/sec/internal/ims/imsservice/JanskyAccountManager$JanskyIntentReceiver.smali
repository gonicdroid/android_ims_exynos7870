.class Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "JanskyAccountManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JanskyIntentReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;->this$0:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;Lcom/sec/internal/ims/imsservice/JanskyAccountManager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/JanskyAccountManager$1;

    .line 305
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;-><init>(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "arg0"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JanskyIntentReceiver: intent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JanskyAccountManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    const-string/jumbo v0, "request_status"

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 312
    .local v0, "status":Z
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.samsung.nsds.action.ALL_LINE_STATUS_CHANGED"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 313
    const/4 v0, 0x1

    .line 316
    :cond_0
    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 317
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;->this$0:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->access$100(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 320
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 321
    const-string v2, "Logout complete reset NativeLine"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;->this$0:Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    .line 324
    :cond_2
    return-void
.end method
