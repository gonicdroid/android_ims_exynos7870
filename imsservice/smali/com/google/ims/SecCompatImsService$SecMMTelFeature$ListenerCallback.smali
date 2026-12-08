.class interface abstract Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;
.super Ljava/lang/Object;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ListenerCallback"
.end annotation


# virtual methods
.method public abstract call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
