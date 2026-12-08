.class Lcom/google/ims/ImsCallSessionImpl$2$1;
.super Landroid/os/Handler;
.source "ImsCallSessionImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/ImsCallSessionImpl$2;->onEnded(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/google/ims/ImsCallSessionImpl$2;


# direct methods
.method constructor <init>(Lcom/google/ims/ImsCallSessionImpl$2;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$1"    # Lcom/google/ims/ImsCallSessionImpl$2;
    .param p2, "x0"    # Landroid/os/Looper;

    .line 1089
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl$2$1;->this$1:Lcom/google/ims/ImsCallSessionImpl$2;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 1092
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1093
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x66

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 1095
    :cond_0
    const-string v0, "EVENT_CALL_ENDED_RETRY"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2$1;->this$1:Lcom/google/ims/ImsCallSessionImpl$2;

    iget-object v0, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1098
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl$2$1;->this$1:Lcom/google/ims/ImsCallSessionImpl$2;

    iget-object v0, v0, Lcom/google/ims/ImsCallSessionImpl$2;->this$0:Lcom/google/ims/ImsCallSessionImpl;

    invoke-static {v0}, Lcom/google/ims/ImsCallSessionImpl;->access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/telephony/ims/ImsReasonInfo;

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1101
    :cond_1
    goto :goto_0

    .line 1100
    :catch_0
    move-exception v0

    .line 1102
    nop

    .line 1106
    :goto_0
    return-void
.end method
