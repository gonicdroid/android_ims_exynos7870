.class public interface abstract Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
.super Ljava/lang/Object;
.source "IEucSystemRequest.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/resip/IEuc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$IEUCMessageData;,
        Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sec/internal/ims/euc/data/resip/IEuc<",
        "Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$IEUCMessageData;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract getMessageData()Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$IEUCMessageData;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract getType()Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;
.end method
