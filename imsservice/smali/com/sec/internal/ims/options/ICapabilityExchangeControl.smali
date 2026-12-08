.class public interface abstract Lcom/sec/internal/ims/options/ICapabilityExchangeControl;
.super Ljava/lang/Object;
.source "ICapabilityExchangeControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;,
        Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    }
.end annotation


# virtual methods
.method public abstract deRegisterService(Ljava/util/List;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation
.end method

.method public abstract isReadyToRequest(I)Z
.end method

.method public abstract readConfig(I)V
.end method

.method public abstract registerService(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;",
            "I)I"
        }
    .end annotation
.end method

.method public abstract requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZJILjava/lang/String;)Z
.end method

.method public abstract reset(I)V
.end method
