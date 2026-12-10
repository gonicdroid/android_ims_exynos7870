.class final Lcom/google/ims/SecCompatImsService$SecImsConfig;
.super Landroid/telephony/ims/stub/ImsConfigImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecImsConfig"
.end annotation


# instance fields
.field private final mSlotId:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 281
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsConfigImplBase;-><init>()V

    .line 282
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecImsConfig;->mSlotId:I

    .line 283
    return-void
.end method


# virtual methods
.method public getConfigInt(I)I
    .registers 4

    .line 287
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;

    invoke-direct {v1, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;-><init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;I)V

    const-string p1, "getConfigInt"

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, v0, v1}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getConfigString(I)Ljava/lang/String;
    .registers 4

    .line 295
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$YroyCpjHAjFGbkIMwaLPsL39vOc;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$YroyCpjHAjFGbkIMwaLPsL39vOc;-><init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;I)V

    const-string p1, "getConfigString"

    const/4 v1, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, v1, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public synthetic lambda$getConfigInt$0$SecCompatImsService$SecImsConfig(ILcom/android/ims/internal/IImsService;)Ljava/lang/Integer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 288
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsConfig;->mSlotId:I

    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p2

    .line 289
    if-eqz p2, :cond_d

    invoke-interface {p2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedValue(I)I

    move-result p1

    goto :goto_e

    :cond_d
    const/4 p1, -0x1

    :goto_e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getConfigString$1$SecCompatImsService$SecImsConfig(ILcom/android/ims/internal/IImsService;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 296
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsConfig;->mSlotId:I

    invoke-interface {p2, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p2

    .line 297
    if-eqz p2, :cond_d

    invoke-interface {p2, p1}, Lcom/android/ims/internal/IImsConfig;->getProvisionedStringValue(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return-object p1
.end method

.method public synthetic lambda$setConfig$2$SecCompatImsService$SecImsConfig(IILcom/android/ims/internal/IImsService;)Ljava/lang/Integer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 304
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsConfig;->mSlotId:I

    invoke-interface {p3, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p3

    .line 305
    if-eqz p3, :cond_d

    invoke-interface {p3, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedValue(II)I

    move-result p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x1

    :goto_e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$setConfig$3$SecCompatImsService$SecImsConfig(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Ljava/lang/Integer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 312
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsConfig;->mSlotId:I

    invoke-interface {p3, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p3

    .line 313
    if-eqz p3, :cond_d

    .line 314
    invoke-interface {p3, p1, p2}, Lcom/android/ims/internal/IImsConfig;->setProvisionedStringValue(ILjava/lang/String;)I

    move-result p1

    goto :goto_e

    :cond_d
    const/4 p1, 0x1

    .line 313
    :goto_e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public setConfig(II)I
    .registers 5

    .line 303
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$8VRTbwAWuIpqiuLRY0Ta9bIroNM;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$8VRTbwAWuIpqiuLRY0Ta9bIroNM;-><init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;II)V

    const-string p1, "setConfigInt"

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, v0, v1}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public setConfig(ILjava/lang/String;)I
    .registers 5

    .line 311
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;-><init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;ILjava/lang/String;)V

    const-string p1, "setConfigString"

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, v0, v1}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method
