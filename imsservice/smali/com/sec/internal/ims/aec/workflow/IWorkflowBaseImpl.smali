.class public interface abstract Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;
.super Ljava/lang/Object;
.source "IWorkflowBaseImpl.java"


# virtual methods
.method public abstract bootCompleted()V
.end method

.method public abstract changeConnectivity()V
.end method

.method public abstract clearAkaToken()V
.end method

.method public abstract clearResource()V
.end method

.method public abstract dump()V
.end method

.method public abstract getAkaToken()Ljava/lang/String;
.end method

.method public abstract getEntitlementForSMSoIp()Z
.end method

.method public abstract getEntitlementForVoLte()Z
.end method

.method public abstract getEntitlementForVoWiFi()Z
.end method

.method public abstract getPushSenderId()Ljava/lang/String;
.end method

.method public abstract getSMSoIpEntitlementStatus()Z
.end method

.method public abstract getVoLteEntitlementStatus()Z
.end method

.method public abstract getVoWiFiActivationMode()I
.end method

.method public abstract getVoWiFiEntitlementStatus()Z
.end method

.method public abstract getVoWiFiPopupMessage()Ljava/lang/String;
.end method

.method public abstract initWorkflow(Ljava/lang/String;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract isEntitlementOngoing()Z
.end method

.method public abstract isSharedAkaToken()Z
.end method

.method public abstract isValidEntitlement()Z
.end method

.method public abstract openVoWiFiWebSheet(Landroid/os/Message;Landroid/os/Messenger;)V
.end method

.method public abstract performEntitlement(Landroid/os/Bundle;)V
.end method

.method public abstract pushMsgReceived(Ljava/lang/String;)V
.end method

.method public abstract pushMsgReceived(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract pushTokenNotReady(Ljava/lang/String;)V
.end method

.method public abstract pushTokenReady(Ljava/lang/String;)V
.end method

.method public abstract setEntitlementOngoing(Z)V
.end method

.method public abstract setSharedAkaToken(Z)V
.end method

.method public abstract setValidEntitlement(Z)V
.end method

.method public abstract webSheetResultReceived(Landroid/os/Bundle;)V
.end method
