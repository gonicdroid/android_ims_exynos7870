.class Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UriGeneratorProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/UriGeneratorProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImsIntentReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/UriGeneratorProvider$1;

    .line 223
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 226
    const-string v0, "REGISTERED"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 228
    .local v0, "isRegister":Z
    invoke-static {}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$400()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMS register - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    if-nez v1, :cond_0

    .line 231
    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$502(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/imsservice/SimManager;)Lcom/sec/internal/ims/imsservice/SimManager;

    .line 234
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 235
    iget-object v1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v1}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$ImsIntentReceiver;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v3}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$700(Lcom/sec/internal/ims/options/UriGeneratorProvider;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    :cond_1
    return-void
.end method
