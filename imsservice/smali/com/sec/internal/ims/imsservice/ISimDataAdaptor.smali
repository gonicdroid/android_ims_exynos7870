.class interface abstract Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;
.super Ljava/lang/Object;
.source "SimManager.java"


# virtual methods
.method public abstract getEmergencyImpu(Ljava/util/List;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public abstract getImpuFromList(Ljava/util/List;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public abstract hasValidMsisdn()Z
.end method

.method public abstract needHandleLoadedAgain(Ljava/lang/String;)Z
.end method
