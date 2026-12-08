.class public interface abstract Lcom/sec/internal/ims/imsservice/ISimManager;
.super Ljava/lang/Object;
.source "ISimManager.java"


# virtual methods
.method public abstract deregisterForSimReady(Landroid/os/Handler;)V
.end method

.method public abstract deregisterForSimRefresh(Landroid/os/Handler;)V
.end method

.method public abstract deregisterForSimRemoved(Landroid/os/Handler;)V
.end method

.method public abstract getDerivedImpi()Ljava/lang/String;
.end method

.method public abstract getDerivedImpu()Ljava/lang/String;
.end method

.method public abstract getDevMno()Lcom/sec/internal/ims/util/Mno;
.end method

.method public abstract getEfImpuList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getEmergencyImpu()Ljava/lang/String;
.end method

.method public abstract getHighestPriorityEhplmn()Ljava/lang/String;
.end method

.method public abstract getImpuFromSim()Ljava/lang/String;
.end method

.method public abstract getImsi()Ljava/lang/String;
.end method

.method public abstract getImsiFromImpi()Ljava/lang/String;
.end method

.method public abstract getLine1Number()Ljava/lang/String;
.end method

.method public abstract getMnoInfo()Landroid/content/ContentValues;
.end method

.method public abstract getNetMno()Lcom/sec/internal/ims/util/Mno;
.end method

.method public abstract getSimEmergencyDomain()Ljava/lang/String;
.end method

.method public abstract getSimMno()Lcom/sec/internal/ims/util/Mno;
.end method

.method public abstract getSimMnoName()Ljava/lang/String;
.end method

.method public abstract getSimOperator()Ljava/lang/String;
.end method

.method public abstract getSimOperatorFromImpi()Ljava/lang/String;
.end method

.method public abstract getSimSlotIndex()I
.end method

.method public abstract getSimState()I
.end method

.method public abstract getSubscriptionId()I
.end method

.method public abstract hasIsim()Z
.end method

.method public abstract hasNoSim()Z
.end method

.method public abstract hasVsim()Z
.end method

.method public abstract isGBASupported()Z
.end method

.method public abstract isISimDataValid()Z
.end method

.method public abstract isLabSimCard()Z
.end method

.method public abstract isOutBoundSIM()Z
.end method

.method public abstract isSimAvailable()Z
.end method

.method public abstract isSimLoaded()Z
.end method

.method public abstract registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForUiccChanged(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract requestIsimAuthentication(Ljava/lang/String;Landroid/os/Message;)V
.end method

.method public abstract requestSoftphoneAuthentication(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V
.end method

.method public abstract setNetworkMode(I)V
.end method

.method public abstract setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V
.end method
