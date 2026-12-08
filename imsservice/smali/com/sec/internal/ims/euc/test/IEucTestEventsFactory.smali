.class public interface abstract Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;
.super Ljava/lang/Object;
.source "IEucTestEventsFactory.java"


# virtual methods
.method public abstract createAcknowledgement(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract createEucData(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/IEucData;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract createNotification(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract createPersistent(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract createSystemRequest(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract createUserConsent(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract createVolatile(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method
