.class public interface abstract Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$MiscEventListener;
.super Ljava/lang/Object;
.source "StackIF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MiscEventListener"
.end annotation


# virtual methods
.method public abstract onAcquireWakelock(J)V
.end method

.method public abstract onAlarmCancelled(I)V
.end method

.method public abstract onAlarmRequested(II)V
.end method

.method public abstract onReleaseWakelock()V
.end method
