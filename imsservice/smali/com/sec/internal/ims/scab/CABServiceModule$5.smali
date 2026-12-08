.class Lcom/sec/internal/ims/scab/CABServiceModule$5;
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

    .line 346
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$5;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 4
    .param p1, "selfChange"    # Z

    .line 349
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 350
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$5;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1200(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$5;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1100(Lcom/sec/internal/ims/scab/CABServiceModule;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getIsDevicePrimary(J)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1002(Lcom/sec/internal/ims/scab/CABServiceModule;Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 351
    return-void
.end method
