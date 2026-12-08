.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;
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

    .line 310
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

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

    .line 355
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 357
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2, p3}, Lcom/android/ims/internal/IImsConfig;->getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 359
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 360
    nop

    .line 361
    return-void

    .line 359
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

    .line 323
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 325
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedStringValue(I)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 327
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 325
    return-object p1

    .line 327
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

    .line 313
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 315
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedValue(I)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 317
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 315
    return p1

    .line 317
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

    .line 396
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 398
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1}, Lcom/android/ims/internal/IImsConfig;->getVideoQuality(Lcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 400
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 401
    nop

    .line 402
    return-void

    .line 400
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

    .line 386
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 388
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2}, Lcom/android/ims/internal/IImsConfig;->getVolteProvisioned()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 390
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 388
    return v2

    .line 390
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

    .line 366
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 368
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/ims/internal/IImsConfig;->setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V

    .line 369
    const/4 v2, 0x0

    if-nez p1, :cond_56

    .line 370
    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I
    invoke-static {v3}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I

    move-result v3

    if-nez v3, :cond_17

    const-string v3, "voicecall_type"

    goto :goto_19

    :cond_17
    const-string v3, "voicecall_type2"

    .line 371
    :goto_19
    const/4 v4, 0x1

    if-ne p3, v4, :cond_1d

    move v4, v2

    .line 372
    :cond_1d
    iget-object v5, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;
    invoke-static {v5}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v3, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 373
    const-string v3, "SecCompatImsService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setFeatureValue VoLTE slot="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I
    invoke-static {v6}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I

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

    .line 377
    :cond_56
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 378
    nop

    .line 379
    if-eqz p4, :cond_5f

    .line 380
    invoke-interface {p4, p1, p2, p3, v2}, Lcom/android/ims/ImsConfigListener;->onSetFeatureResponse(IIII)V

    .line 382
    :cond_5f
    return-void

    .line 377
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

    .line 344
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 346
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedStringValue(ILjava/lang/String;)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 348
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 346
    return p1

    .line 348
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

    .line 333
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 335
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedValue(II)I

    move-result p1
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    .line 337
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 335
    return p1

    .line 337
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

    .line 407
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 409
    :try_start_4
    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;->val$base:Lcom/android/ims/internal/IImsConfig;

    invoke-interface {v2, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setVideoQuality(ILcom/android/ims/ImsConfigListener;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 411
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 412
    nop

    .line 413
    return-void

    .line 411
    :catchall_e
    move-exception p1

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method
