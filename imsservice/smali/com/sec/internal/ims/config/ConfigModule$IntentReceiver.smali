.class Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ConfigModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IntentReceiver"
.end annotation


# static fields
.field private static final ACTION_AIRPLANE_MODE:Ljava/lang/String; = "android.intent.action.AIRPLANE_MODE"

.field private static final ACTION_BOOT_COMPLETED:Ljava/lang/String; = "android.intent.action.BOOT_COMPLETED"


# instance fields
.field private mIntentFilter:Landroid/content/IntentFilter;

.field final synthetic this$0:Lcom/sec/internal/ims/config/ConfigModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/ConfigModule;)V
    .locals 1

    .line 2265
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2267
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    .line 2268
    iget-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2269
    return-void
.end method


# virtual methods
.method public addActionAirplaneMode()V
    .locals 2

    .line 2302
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2303
    return-void
.end method

.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    .line 2306
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->mIntentFilter:Landroid/content/IntentFilter;

    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 2273
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 2278
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2279
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendEmptyMessage(I)Z

    goto/16 :goto_2

    .line 2280
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2281
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 2282
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_2

    .line 2283
    goto :goto_0

    .line 2285
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_5

    .line 2286
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    invoke-static {v2}, Lcom/sec/internal/ims/config/ConfigModule;->access$000(Lcom/sec/internal/ims/config/ConfigModule;)Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getAirplaneModeStatus(Landroid/content/Context;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2287
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigModule;->access$100(Lcom/sec/internal/ims/config/ConfigModule;I)I

    move-result v2

    .line 2288
    .local v2, "ver":I
    if-lez v2, :cond_3

    .line 2289
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigModule;->access$200()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ Airplane mode ON ] set mNeedRetryOverWifi to true, Autoconfig version = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2290
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->access$302(Lcom/sec/internal/ims/config/ConfigModule;Z)Z

    .line 2292
    .end local v2    # "ver":I
    :cond_3
    goto :goto_1

    .line 2293
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigModule;->access$200()Ljava/lang/String;

    move-result-object v2

    const-string v4, "[ Airplane mode OFF ] clear mNeedRetryOverWifi to false"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2294
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigModule;->access$302(Lcom/sec/internal/ims/config/ConfigModule;Z)Z

    .line 2297
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_5
    :goto_1
    goto :goto_0

    .line 2299
    :cond_6
    :goto_2
    return-void

    .line 2274
    :cond_7
    :goto_3
    return-void
.end method
