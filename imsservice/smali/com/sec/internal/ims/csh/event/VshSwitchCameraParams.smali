.class public Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;
.super Ljava/lang/Object;
.source "VshSwitchCameraParams.java"


# instance fields
.field public mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/csh/ICshSuccessCallback;)V
    .locals 0
    .param p1, "callback"    # Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/sec/internal/ims/csh/event/VshSwitchCameraParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 22
    return-void
.end method
