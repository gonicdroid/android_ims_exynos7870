.class public interface abstract Lcom/sec/internal/ims/im/IGetter;
.super Ljava/lang/Object;
.source "IGetter.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IModuleInterface;


# virtual methods
.method public abstract getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMessage(I)Lcom/sec/internal/ims/im/MessageBase;
.end method

.method public abstract getMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            "Ljava/lang/Long;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMessages(Ljava/util/Collection;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getNetwork(I)Landroid/net/Network;
.end method

.method public abstract getOwnUris(ILcom/sec/ims/util/ImsUri;)Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPendingMessage(I)Lcom/sec/internal/ims/im/MessageBase;
.end method

.method public abstract getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.end method

.method public abstract getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
.end method

.method public abstract onRequestIncomingFtTransferPath()Ljava/lang/String;
.end method
