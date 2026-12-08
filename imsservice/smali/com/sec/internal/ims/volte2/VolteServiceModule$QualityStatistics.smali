.class Lcom/sec/internal/ims/volte2/VolteServiceModule$QualityStatistics;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QualityStatistics"
.end annotation


# static fields
.field public static final ACTIONQUALITYSTATISTICS:Ljava/lang/String; = "com.sec.android.statistics.VZW_QUALITY_STATISTICS"

.field public static final EVENTNAME:Ljava/lang/String; = "H015"

.field public static final EVENTTYPE:Ljava/lang/String; = "event_type"


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 1

    .line 5459
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$QualityStatistics;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5460
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QualityStatistics"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5461
    return-void
.end method


# virtual methods
.method public sendQualityStatisticsEvent()V
    .locals 3

    .line 5464
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$QualityStatistics;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1200(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Lcom/sec/internal/ims/volte2/VolteServiceModule$QualityStatistics;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5465
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sendQualityStatisticsEvent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5467
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 5468
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.android.statistics.VZW_QUALITY_STATISTICS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 5469
    const-string v1, "event_type"

    const-string v2, "H015"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5470
    const-string v1, "com.vzw.qualitydatalog"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 5471
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$QualityStatistics;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 5472
    .end local v0    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 5473
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sendQualityStatisticsEvent : Don\'t need to send event"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5475
    :goto_0
    return-void
.end method
