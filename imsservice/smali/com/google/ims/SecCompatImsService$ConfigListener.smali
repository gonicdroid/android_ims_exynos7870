.class Lcom/google/ims/SecCompatImsService$ConfigListener;
.super Lcom/android/ims/ImsConfigListener$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ConfigListener"
.end annotation


# instance fields
.field private final mCapability:I

.field private final mLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mNetwork:I


# direct methods
.method constructor <init>(IILjava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 325
    invoke-direct {p0}, Lcom/android/ims/ImsConfigListener$Stub;-><init>()V

    .line 326
    iput p1, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mCapability:I

    .line 327
    iput p2, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mNetwork:I

    .line 328
    iput-object p3, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 329
    return-void
.end method


# virtual methods
.method public getFeatureValueReceived(I)V
    .registers 2

    .line 356
    return-void
.end method

.method public onGetFeatureResponse(IIII)V
    .registers 5

    .line 333
    iget p4, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mCapability:I

    if-ne p1, p4, :cond_10

    iget p1, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mNetwork:I

    if-ne p2, p1, :cond_10

    .line 334
    invoke-virtual {p0, p3}, Lcom/google/ims/SecCompatImsService$ConfigListener;->getFeatureValueReceived(I)V

    .line 335
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 337
    :cond_10
    return-void
.end method

.method public onGetVideoQuality(II)V
    .registers 3

    .line 349
    return-void
.end method

.method public onSetFeatureResponse(IIII)V
    .registers 5

    .line 341
    iget p4, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mCapability:I

    if-ne p1, p4, :cond_10

    iget p1, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mNetwork:I

    if-ne p2, p1, :cond_10

    .line 342
    invoke-virtual {p0, p3}, Lcom/google/ims/SecCompatImsService$ConfigListener;->setFeatureValueReceived(I)V

    .line 343
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$ConfigListener;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 345
    :cond_10
    return-void
.end method

.method public onSetVideoQuality(I)V
    .registers 2

    .line 353
    return-void
.end method

.method public setFeatureValueReceived(I)V
    .registers 2

    .line 359
    return-void
.end method
