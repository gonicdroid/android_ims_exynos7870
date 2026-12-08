.class public interface abstract Lcom/sec/internal/ims/imsservice/handler/intf/ISipDialogInterface;
.super Ljava/lang/Object;
.source "ISipDialogInterface.java"


# virtual methods
.method public abstract openSipDialog(Z)V
.end method

.method public abstract registerForEvent(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract sendSip(ILjava/lang/String;Landroid/os/Message;)Z
.end method

.method public abstract unregisterForEvent(Landroid/os/Handler;)V
.end method
