.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;
.super Lcom/android/ims/internal/IImsConfig$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getConfigInterface()Lcom/android/ims/internal/IImsConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field final synthetic val$base:Lcom/android/ims/internal/IImsConfig;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsConfig;)V
    .registers 3

    .line 593
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-direct {p0}, Lcom/android/ims/internal/IImsConfig$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 638
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 640
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2, p3}, Lcom/android/ims/internal/IImsConfig;->getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 642
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 643
    nop

    .line 644
    return-void

    .line 642
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getProvisionedStringValue(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 606
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 608
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedStringValue(I)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 610
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 608
    return-object p1

    .line 610
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getProvisionedValue(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 596
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 598
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedValue(I)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 600
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 598
    return p1

    .line 600
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getVideoQuality(Lcom/android/ims/ImsConfigListener;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 679
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 681
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getVideoQuality(Lcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 683
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 684
    nop

    .line 685
    return-void

    .line 683
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getVolteProvisioned()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 669
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 671
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2}, Lcom/android/ims/internal/IImsConfig;->getVolteProvisioned()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 673
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 671
    return v2

    .line 673
    :catchall_e
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v2
.end method

.method public setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 649
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 651
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/ims/internal/IImsConfig;->setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V

    .line 652
    const/4 v2, 0x0

    if-nez p1, :cond_56

    .line 653
    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I
    invoke-static {v3}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$900(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I

    move-result v3

    if-nez v3, :cond_17

    const-string v3, "voicecall_type"

    goto :goto_19

    :cond_17
    const-string v3, "voicecall_type2"

    .line 654
    :goto_19
    const/4 v4, 0x1

    if-ne p3, v4, :cond_1d

    move v4, v2

    .line 655
    :cond_1d
    iget-object v5, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;
    invoke-static {v5}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$1000(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v3, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 656
    const-string v3, "SecCompatImsService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setFeatureValue VoLTE slot="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I
    invoke-static {v6}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$900(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " val="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " -> voicecall_type="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_4 .. :try_end_56} :catchall_60

    .line 660
    :cond_56
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 661
    nop

    .line 662
    if-eqz p4, :cond_5f

    .line 663
    invoke-interface {p4, p1, p2, p3, v2}, Lcom/android/ims/ImsConfigListener;->onSetFeatureResponse(IIII)V

    .line 665
    :cond_5f
    return-void

    .line 660
    :catchall_60
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public setProvisionedStringValue(ILjava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 627
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 629
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedStringValue(ILjava/lang/String;)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 631
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 629
    return p1

    .line 631
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public setProvisionedValue(II)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 616
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 618
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedValue(II)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 620
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 618
    return p1

    .line 620
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public setVideoQuality(ILcom/android/ims/ImsConfigListener;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 690
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 692
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setVideoQuality(ILcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 694
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 695
    nop

    .line 696
    return-void

    .line 694
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method
