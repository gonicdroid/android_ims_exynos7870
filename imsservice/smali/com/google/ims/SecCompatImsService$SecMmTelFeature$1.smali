.class Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;
.super Landroid/content/BroadcastReceiver;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService$SecMmTelFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V
    .registers 2

    .line 571
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onReceive$0$SecCompatImsService$SecMmTelFeature$1(Ljava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 580
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$500(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I

    move-result v0

    invoke-interface {p2, v0, p1}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 574
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingAction:Ljava/lang/String;
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    .line 575
    return-void

    .line 577
    :cond_11
    const-string p1, "android:imsCallID"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Incoming call broadcast slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " callId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    const/4 v0, 0x0

    new-instance v2, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;

    invoke-direct {v2, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;Ljava/lang/String;)V

    const-string v3, "getPendingCallSession"

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {v3, v0, v2}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsCallSession;

    # invokes: Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->access$400(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object v0

    .line 581
    if-eqz v0, :cond_59

    .line 582
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->notifyIncomingCallSession(Lcom/android/ims/internal/IImsCallSession;Landroid/os/Bundle;)V

    goto :goto_6d

    .line 584
    :cond_59
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Couldn\'t get pending call session callId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    :goto_6d
    return-void
.end method
