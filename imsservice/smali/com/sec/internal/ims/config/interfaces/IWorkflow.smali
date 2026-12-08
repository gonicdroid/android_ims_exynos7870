.class public interface abstract Lcom/sec/internal/ims/config/interfaces/IWorkflow;
.super Ljava/lang/Object;
.source "IWorkflow.java"


# virtual methods
.method public abstract IsConfigOngoing()Z
.end method

.method public abstract changeOpMode(Z)V
.end method

.method public abstract checkNetworkConnectivity()Z
.end method

.method public abstract cleanup()V
.end method

.method public abstract clearAutoConfigStorage()V
.end method

.method public abstract clearToken()V
.end method

.method public abstract closeStorage()V
.end method

.method public abstract forceAutoConfig(Z)V
.end method

.method public abstract forceAutoConfigNeedResetConfig(Z)V
.end method

.method public abstract getLastErrorCode()I
.end method

.method public abstract handleMSISDNDialog()V
.end method

.method public abstract init()V
.end method

.method public abstract loadCurConfig(Z)V
.end method

.method public abstract onBootCompleted()V
.end method

.method public abstract onDefaultSmsPackageChanged()V
.end method

.method public abstract reInitIfNeeded()V
.end method

.method public abstract read(Ljava/lang/String;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
.end method

.method public abstract sendMsisdnNumber(Ljava/lang/String;)V
.end method

.method public abstract sendVerificationCode(Ljava/lang/String;)V
.end method

.method public abstract setNetwork(Landroid/net/Network;I)V
.end method

.method public abstract startAutoConfig(Z)V
.end method

.method public abstract startAutoConfigDualsim(Z)V
.end method

.method public abstract stopWorkFlow()V
.end method

.method public abstract unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
.end method
