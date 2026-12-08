.class public interface abstract Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;
.super Ljava/lang/Object;
.source "IServiceAvailabilityEventListener.java"


# virtual methods
.method public abstract onServiceAvailabilityUpdate(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/sec/ims/util/ImsUri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/Date;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method
