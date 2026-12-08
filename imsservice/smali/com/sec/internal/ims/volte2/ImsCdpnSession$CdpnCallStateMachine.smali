.class public Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.source "ImsCdpnSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCdpnSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CdpnCallStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;
    }
.end annotation


# static fields
.field private static final EVT_TRANSFER_TIMEOUT:I = 0x18f

.field private static final TRANSFER_TIMEOUT_MILLIS:I = 0x2bf20


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/volte2/ImsCdpnSession;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 1
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsCdpnSession;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 42
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsCdpnSession;

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;Landroid/os/Looper;)V

    .line 46
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    .line 48
    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;
    .param p1, "x1"    # I

    .line 36
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCdpnSession$CdpnCallStateMachine;->removeMessages(I)V

    return-void
.end method
