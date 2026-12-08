.class Lcom/sec/internal/ims/config/VowifiConfig$1;
.super Landroid/database/ContentObserver;
.source "VowifiConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/VowifiConfig;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/VowifiConfig;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/VowifiConfig;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/VowifiConfig;
    .param p2, "x0"    # Landroid/os/Handler;

    .line 87
    iput-object p1, p0, Lcom/sec/internal/ims/config/VowifiConfig$1;->this$0:Lcom/sec/internal/ims/config/VowifiConfig;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 4
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 90
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Phone:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/VowifiConfig$1;->this$0:Lcom/sec/internal/ims/config/VowifiConfig;

    invoke-static {v2}, Lcom/sec/internal/ims/config/VowifiConfig;->access$000(Lcom/sec/internal/ims/config/VowifiConfig;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", Uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VowifiConfig"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    const-string/jumbo v1, "wifi_call_enable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, -0x1

    if-eqz v1, :cond_0

    .line 93
    const-string/jumbo v1, "reset NODE_VOWIFI_CALL_ENABLE"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig$1;->this$0:Lcom/sec/internal/ims/config/VowifiConfig;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/config/VowifiConfig;->access$102(Lcom/sec/internal/ims/config/VowifiConfig;I)I

    goto :goto_0

    .line 95
    :cond_0
    const-string/jumbo v1, "wifi_call_preferred"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 96
    const-string/jumbo v1, "reset NODE_VOWIFI_CALL_PREFERRED"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig$1;->this$0:Lcom/sec/internal/ims/config/VowifiConfig;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/config/VowifiConfig;->access$202(Lcom/sec/internal/ims/config/VowifiConfig;I)I

    goto :goto_0

    .line 98
    :cond_1
    const-string/jumbo v1, "wifi_call_when_roaming"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 99
    const-string/jumbo v1, "reset NODE_VOWIFI_CALL_WHEN_ROAMING"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig$1;->this$0:Lcom/sec/internal/ims/config/VowifiConfig;

    invoke-static {v1, v3}, Lcom/sec/internal/ims/config/VowifiConfig;->access$302(Lcom/sec/internal/ims/config/VowifiConfig;I)I

    .line 102
    :cond_2
    :goto_0
    return-void
.end method
