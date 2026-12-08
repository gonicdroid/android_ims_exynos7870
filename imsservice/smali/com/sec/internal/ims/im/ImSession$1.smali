.class Lcom/sec/internal/ims/im/ImSession$1;
.super Ljava/lang/Object;
.source "ImSession.java"

# interfaces
.implements Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/im/ImSession;->downloadGroupIcon(Lcom/sec/internal/ims/im/ImIconData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImSession;

.field final synthetic val$iconData:Lcom/sec/internal/ims/im/ImIconData;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImIconData;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 6283
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession$1;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iput-object p2, p0, Lcom/sec/internal/ims/im/ImSession$1;->val$iconData:Lcom/sec/internal/ims/im/ImIconData;

    iput-object p3, p0, Lcom/sec/internal/ims/im/ImSession$1;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(Lcom/sec/internal/ims/im/CancelReason;II)V
    .locals 3
    .param p1, "reason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p2, "retryTime"    # I
    .param p3, "errorCode"    # I

    .line 6297
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading Group Icon was failed : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6299
    return-void
.end method

.method public onCompleted(J)V
    .locals 3
    .param p1, "transferred"    # J

    .line 6290
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading Group Icon has been completed : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6292
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$1;->val$iconData:Lcom/sec/internal/ims/im/ImIconData;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$1;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImIconData;->setIconLocation(Ljava/lang/String;)V

    .line 6293
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession$1;->this$0:Lcom/sec/internal/ims/im/ImSession;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession$1;->val$iconData:Lcom/sec/internal/ims/im/ImIconData;

    const/16 v2, 0x428

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 6294
    return-void
.end method

.method public onProgressUpdate(J)V
    .locals 3
    .param p1, "transferred"    # J

    .line 6286
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Downloading Group Icon : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6287
    return-void
.end method
