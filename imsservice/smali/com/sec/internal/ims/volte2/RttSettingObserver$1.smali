.class Lcom/sec/internal/ims/volte2/RttSettingObserver$1;
.super Landroid/database/ContentObserver;
.source "RttSettingObserver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/RttSettingObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/RttSettingObserver;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/RttSettingObserver;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/RttSettingObserver;
    .param p2, "x0"    # Landroid/os/Handler;

    .line 29
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/RttSettingObserver$1;->this$0:Lcom/sec/internal/ims/volte2/RttSettingObserver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 5
    .param p1, "selfChange"    # Z

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/RttSettingObserver$1;->this$0:Lcom/sec/internal/ims/volte2/RttSettingObserver;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/RttSettingObserver;->access$000(Lcom/sec/internal/ims/volte2/RttSettingObserver;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const-string/jumbo v2, "preferred_rtt_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 33
    .local v0, "rttModeSetting":I
    invoke-static {}, Lcom/sec/internal/ims/volte2/RttSettingObserver;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RttSettingObserver onChange: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/RttSettingObserver$1;->this$0:Lcom/sec/internal/ims/volte2/RttSettingObserver;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/RttSettingObserver;->access$200(Lcom/sec/internal/ims/volte2/RttSettingObserver;)Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->setRttMode(II)V

    .line 35
    return-void
.end method
