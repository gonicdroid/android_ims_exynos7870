.class Lcom/sec/internal/ims/scab/CABServiceModule$6;
.super Landroid/database/ContentObserver;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/scab/CABServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/scab/CABServiceModule;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p2, "x0"    # Landroid/os/Handler;

    .line 354
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$6;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2
    .param p1, "selfChange"    # Z

    .line 357
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 358
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AccountEmail changes"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$6;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1200(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getAccountEmail()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1302(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;

    .line 360
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$6;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 361
    return-void
.end method
