.class public interface abstract Lcom/sec/internal/ims/euc/workflow/IModuleLifecycleListener;
.super Ljava/lang/Object;
.source "IModuleLifecycleListener.java"


# virtual methods
.method public abstract discard(Ljava/lang/String;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract load(Ljava/lang/String;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method
