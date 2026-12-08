.class Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;
.super Ljava/lang/Object;
.source "ResipMediaHandler.java"

# interfaces
.implements Lcom/sec/sve/SecVideoEngineManager$ConnectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;-><init>(Landroid/os/Looper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 377
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 2

    .line 388
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sve connected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z

    .line 390
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2602(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z

    .line 391
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    const/16 v1, 0x12d

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->sendEmptyMessage(I)Z

    .line 392
    return-void
.end method

.method public onDisconnected()V
    .locals 4

    .line 380
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "sve disconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2502(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z

    .line 382
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2602(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;Z)Z

    .line 383
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$2;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    const/16 v1, 0x12c

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->sendEmptyMessageDelayed(IJ)Z

    .line 384
    return-void
.end method
