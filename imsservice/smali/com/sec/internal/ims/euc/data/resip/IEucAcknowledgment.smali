.class public interface abstract Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
.super Ljava/lang/Object;
.source "IEucAcknowledgment.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/resip/IEuc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment$IEUCMessageData;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sec/internal/ims/euc/data/resip/IEuc<",
        "Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment$IEUCMessageData;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment$IEUCMessageData;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public bridge synthetic getDefaultData()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 17
    invoke-interface {p0}, Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;->getDefaultData()Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment$IEUCMessageData;

    move-result-object v0

    return-object v0
.end method
