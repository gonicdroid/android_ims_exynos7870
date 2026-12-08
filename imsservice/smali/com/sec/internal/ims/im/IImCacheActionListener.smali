.class public interface abstract Lcom/sec/internal/ims/im/IImCacheActionListener;
.super Ljava/lang/Object;
.source "IImCacheActionListener.java"


# virtual methods
.method public abstract updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
.end method

.method public abstract updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation
.end method

.method public abstract updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
.end method

.method public abstract updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation
.end method
