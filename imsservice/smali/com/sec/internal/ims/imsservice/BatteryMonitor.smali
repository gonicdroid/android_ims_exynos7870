.class public Lcom/sec/internal/ims/imsservice/BatteryMonitor;
.super Ljava/lang/Object;
.source "BatteryMonitor.java"


# static fields
.field public static final BATTERY_INTENT_FILTER:Landroid/content/IntentFilter;


# instance fields
.field private mBatteryLevel:I

.field private mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->BATTERY_INTENT_FILTER:Landroid/content/IntentFilter;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const/16 v0, 0x64

    iput v0, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->mBatteryLevel:I

    .line 26
    new-instance v0, Lcom/sec/internal/ims/imsservice/BatteryMonitor$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/BatteryMonitor$1;-><init>(Lcom/sec/internal/ims/imsservice/BatteryMonitor;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 37
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->mReceiver:Landroid/content/BroadcastReceiver;

    sget-object v1, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->BATTERY_INTENT_FILTER:Landroid/content/IntentFilter;

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 38
    return-void
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/imsservice/BatteryMonitor;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/BatteryMonitor;
    .param p1, "x1"    # I

    .line 20
    iput p1, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->mBatteryLevel:I

    return p1
.end method


# virtual methods
.method public getBatteryLevel()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->mBatteryLevel:I

    return v0
.end method
