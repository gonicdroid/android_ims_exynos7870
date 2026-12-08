.class public interface abstract Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager$IDisplayCallback;
.super Ljava/lang/Object;
.source "IEucDisplayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IDisplayCallback"
.end annotation


# virtual methods
.method public abstract onSuccess(Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Ljava/lang/String;)V
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
.end method
