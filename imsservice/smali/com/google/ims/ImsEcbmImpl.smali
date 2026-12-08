.class public Lcom/google/ims/ImsEcbmImpl;
.super Lcom/android/ims/internal/IImsEcbm$Stub;
.source "ImsEcbmImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImsEcbmImpl"


# instance fields
.field private miImsEcbmListener:Lcom/android/ims/internal/IImsEcbmListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/android/ims/internal/IImsEcbm$Stub;-><init>()V

    .line 14
    return-void
.end method


# virtual methods
.method public enterEmergencyCallbackMode()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 35
    const-string v0, "ImsEcbmImpl"

    const-string v1, "enterEmergencyCallbackMode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    iget-object v0, p0, Lcom/google/ims/ImsEcbmImpl;->miImsEcbmListener:Lcom/android/ims/internal/IImsEcbmListener;

    invoke-interface {v0}, Lcom/android/ims/internal/IImsEcbmListener;->enteredECBM()V

    .line 37
    return-void
.end method

.method public exitEmergencyCallbackMode()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    const-string v0, "ImsEcbmImpl"

    const-string v1, "exitEmergencyCallbackMode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    iget-object v0, p0, Lcom/google/ims/ImsEcbmImpl;->miImsEcbmListener:Lcom/android/ims/internal/IImsEcbmListener;

    invoke-interface {v0}, Lcom/android/ims/internal/IImsEcbmListener;->exitedECBM()V

    .line 32
    return-void
.end method

.method public setListener(Lcom/android/ims/internal/IImsEcbmListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/android/ims/internal/IImsEcbmListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const-string v0, "ImsEcbmImpl"

    const-string/jumbo v1, "setListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    iput-object p1, p0, Lcom/google/ims/ImsEcbmImpl;->miImsEcbmListener:Lcom/android/ims/internal/IImsEcbmListener;

    .line 23
    return-void
.end method
