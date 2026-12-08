.class Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "DialogAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/DialogAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Receiver"
.end annotation


# static fields
.field private static final ACTION_SIM_STATE_CHANGED:Ljava/lang/String; = "android.intent.action.SIM_STATE_CHANGED"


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

.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/DialogAdapter;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V
    .locals 2

    .line 178
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 175
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 176
    const-string p1, "android.intent.action.SIM_STATE_CHANGED"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilterAction:Ljava/util/List;

    .line 179
    invoke-static {}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$100()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Receiver"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 181
    iget-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilterAction:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 182
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 183
    .end local v0    # "action":Ljava/lang/String;
    goto :goto_0

    .line 184
    :cond_0
    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->mIntentFilter:Landroid/content/IntentFilter;

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 188
    invoke-static {}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$400(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState()I

    move-result v0

    .line 191
    .local v0, "simState":I
    invoke-static {}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$100()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sim state:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Landroid/app/AlertDialog;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 193
    invoke-static {}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sim state : HANDLE_SIM_STATE_ABSENT"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->this$0:Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    const/4 v2, 0x6

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->access$500(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendMessage(Landroid/os/Message;)Z

    .line 197
    .end local v0    # "simState":I
    :cond_0
    return-void
.end method
