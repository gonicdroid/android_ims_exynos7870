.class public interface abstract Lcom/sec/internal/ims/euc/data/resip/IEucNotification$IEucMessageData;
.super Ljava/lang/Object;
.source "IEucNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IEucMessageData"
.end annotation


# virtual methods
.method public abstract getOkButton()Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract getSubject()Ljava/lang/String;
.end method

.method public abstract getText()Ljava/lang/String;
.end method
