.class interface abstract Lcom/google/ims/SecCompatImsService$RemoteAction;
.super Ljava/lang/Object;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "RemoteAction"
.end annotation


# virtual methods
.method public abstract run(Lcom/android/ims/internal/IImsService;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
