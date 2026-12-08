.class Lcom/google/ims/ImsSmsImpl$1;
.super Landroid/os/Handler;
.source "ImsSmsImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/ImsSmsImpl;-><init>(Landroid/content/Context;ILandroid/telephony/ims/aidl/IImsSmsListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/ImsSmsImpl;


# direct methods
.method constructor <init>(Lcom/google/ims/ImsSmsImpl;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/google/ims/ImsSmsImpl;
    .param p2, "x0"    # Landroid/os/Looper;

    .line 208
    iput-object p1, p0, Lcom/google/ims/ImsSmsImpl$1;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 211
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$1;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v0}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 216
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsSmsImpl$1;->this$0:Lcom/google/ims/ImsSmsImpl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    const/4 v3, 0x3

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/sms/SmsResponse;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/google/ims/ImsSmsImpl;->access$200(Lcom/google/ims/ImsSmsImpl;IIILcom/sec/internal/ims/sms/SmsResponse;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 219
    goto :goto_0

    .line 217
    :catchall_0
    move-exception v0

    .line 218
    .local v0, "t":Ljava/lang/Throwable;
    iget-object v1, p0, Lcom/google/ims/ImsSmsImpl$1;->this$0:Lcom/google/ims/ImsSmsImpl;

    invoke-static {v1}, Lcom/google/ims/ImsSmsImpl;->access$100(Lcom/google/ims/ImsSmsImpl;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "exception during sms retry"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    .end local v0    # "t":Ljava/lang/Throwable;
    nop

    .line 223
    :goto_0
    return-void
.end method
