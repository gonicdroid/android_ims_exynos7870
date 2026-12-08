.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;
.super Ljava/lang/Object;
.source "SoftphoneClient.java"

# interfaces
.implements Lcom/sec/ims/ImsManager$ConnectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Looper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 229
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Connected to ImsService."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/ims/ImsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$000(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/ims/IImsRegistrationListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsManager;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 235
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 236
    :cond_0
    return-void
.end method

.method public onDisconnected()V
    .locals 2

    .line 240
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Disconnected from ImsService."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 241
    return-void
.end method
