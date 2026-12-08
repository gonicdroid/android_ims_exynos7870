.class Lcom/sec/internal/ims/options/ContactCache$ContactObserver;
.super Landroid/database/ContentObserver;
.source "ContactCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/ContactCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContactObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/ContactCache;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/options/ContactCache;Landroid/os/Handler;)V
    .locals 0
    .param p2, "handler"    # Landroid/os/Handler;

    .line 701
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache$ContactObserver;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    .line 702
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 703
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 2
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 707
    const-string v0, "ContactCache"

    const-string v1, "===== Contact updated. ====="

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache$ContactObserver;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v1}, Lcom/sec/internal/ims/options/ContactCache;->access$500(Lcom/sec/internal/ims/options/ContactCache;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 710
    const-string v1, "No SIM available. bail."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    return-void

    .line 714
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$ContactObserver;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    .line 715
    return-void
.end method
