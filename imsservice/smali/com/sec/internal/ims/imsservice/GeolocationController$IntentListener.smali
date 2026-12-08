.class Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;
.super Ljava/lang/Object;
.source "GeolocationController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/GeolocationController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IntentListener"
.end annotation


# instance fields
.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController;)V
    .locals 0

    .line 618
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 627
    new-instance p1, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;

    invoke-direct {p1, p0}, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener$1;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;)V

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/imsservice/GeolocationController$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/GeolocationController$1;

    .line 618
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;

    .line 618
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 620
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 621
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.epdg.EPDG_SSID_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 622
    const-string v1, "com.sec.internal.ims.imsservice.periodic_lu"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 623
    const-string v1, "android.location.PROVIDERS_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 624
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$700(Lcom/sec/internal/ims/imsservice/GeolocationController;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$IntentListener;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 625
    return-void
.end method
