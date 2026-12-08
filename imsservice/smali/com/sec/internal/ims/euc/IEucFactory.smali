.class public interface abstract Lcom/sec/internal/ims/euc/IEucFactory;
.super Ljava/lang/Object;
.source "IEucFactory.java"


# virtual methods
.method public abstract combine(Ljava/util/List;Ljava/util/List;)Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IEucData;",
            ">;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IDialogData;",
            ">;)",
            "Ljava/lang/Iterable<",
            "Lcom/sec/internal/ims/euc/data/IEucQuery;",
            ">;"
        }
    .end annotation
.end method

.method public abstract createDialogData(Lcom/sec/internal/ims/euc/data/EucMessageKey;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/IDialogData;
    .param p1    # Lcom/sec/internal/ims/euc/data/EucMessageKey;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;)Lcom/sec/internal/ims/euc/data/IEucQuery;
.end method

.method public abstract createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucNotification;)Lcom/sec/internal/ims/euc/data/IEucQuery;
.end method

.method public abstract createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)Lcom/sec/internal/ims/euc/data/IEucQuery;
.end method

.method public abstract createEucData(Lcom/sec/internal/ims/euc/data/EucMessageKey;ZLjava/lang/String;ZLcom/sec/internal/ims/euc/data/EucState;JLjava/lang/Long;)Lcom/sec/internal/ims/euc/data/IEucData;
    .param p1    # Lcom/sec/internal/ims/euc/data/EucMessageKey;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Lcom/sec/internal/ims/euc/data/EucState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method
