.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EmergencyCallStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;,
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;,
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;,
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;,
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;
    }
.end annotation


# static fields
.field private static final EVENT_EMERGENCY_REGISTERED:I = 0x38f


# instance fields
.field private mEmergencyRegistered:Z

.field private mHasEstablished:Z

.field private mNextPcscfChangedWorking:Z

.field private mRequstedStopPDN:Z

.field private mStartDelayed:Z

.field protected mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 1
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 117
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 118
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;Landroid/os/Looper;)V

    .line 111
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mHasEstablished:Z

    .line 112
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 113
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mEmergencyRegistered:Z

    .line 114
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mNextPcscfChangedWorking:Z

    .line 115
    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mStartDelayed:Z

    .line 119
    iput-object p0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 122
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    .line 123
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$OutgoingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    .line 124
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$AlertingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    .line 125
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    .line 126
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$EndingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    .line 127
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 106
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mStartDelayed:Z

    return v0
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mStartDelayed:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 106
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 106
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mHasEstablished:Z

    return v0
.end method

.method static synthetic access$3302(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mHasEstablished:Z

    return p1
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 106
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mEmergencyRegistered:Z

    return v0
.end method

.method static synthetic access$602(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mEmergencyRegistered:Z

    return p1
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # I

    .line 106
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 106
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mNextPcscfChangedWorking:Z

    return v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    .param p1, "x1"    # Z

    .line 106
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mNextPcscfChangedWorking:Z

    return p1
.end method


# virtual methods
.method handleE911Fail()V
    .locals 5

    .line 692
    const-string v0, "ImsEmergencySession"

    const-string v1, "[ANY_STATE] handleE911Fail()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x30000020

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 695
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    new-instance v1, Lcom/sec/ims/util/SipError;

    const/16 v2, 0x44f

    const-string v3, "Tlte_911fail"

    invoke-direct {v1, v2, v3}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/16 v4, 0x38f

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 697
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_1

    .line 698
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    .line 699
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    .line 700
    .local v0, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v0, :cond_1

    .line 701
    const-string v1, "mmtel"

    .line 702
    .local v1, "service":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isVideoCall(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 703
    const-string v1, "mmtel-video"

    .line 705
    :cond_0
    new-instance v2, Lcom/sec/ims/util/SipError;

    const/16 v3, 0x9cb

    invoke-direct {v2, v3}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    .line 709
    .end local v0    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v1    # "service":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 14
    .param p1, "msg"    # Landroid/os/Message;

    .line 713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ANY_STATE] unhandledMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsEmergencySession"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 714
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_1

    .line 715
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v3, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 716
    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 717
    .local v0, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v0, :cond_0

    .line 718
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    .line 720
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 724
    .end local v0    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    :goto_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_1f

    const/4 v4, 0x3

    const-string v5, "Disconnect Emergency PDN."

    const-wide/16 v6, 0x1f4

    if-eq v0, v4, :cond_19

    const/4 v2, 0x4

    const/16 v4, 0x133

    if-eq v0, v2, :cond_e

    const-string v2, "[ANY_STATE] TMO_E911 stopEmergencyRegistration and redial to IMS PDN"

    const-string v5, "[ANY_STATE] TMO_E911 CSFB"

    const/16 v8, 0x132

    const/16 v9, 0x130

    const/16 v10, 0x12f

    if-eq v0, v10, :cond_2

    if-eq v0, v9, :cond_b

    if-eq v0, v8, :cond_8

    if-eq v0, v4, :cond_7

    goto/16 :goto_4

    .line 726
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_7

    .line 727
    const-string v0, "[ANY_STATE] TMO_E911 E1 timer expired"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 729
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttEmergencyCall(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 730
    const-string v0, "[ANY_STATE] TMO_E911 RTT end call"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 732
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v12, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 733
    invoke-interface {v4, v11, v12}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 732
    invoke-interface {v0, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isPdnConnected(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v0

    .line 734
    .local v0, "emergencyPdnConnected":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[ANY_STATE] TMO_E911 emergencyPdnConnected ="

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    if-nez v0, :cond_5

    .line 736
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v4, v11}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isRoaming(I)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v4, v11}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isRegisteredOverLte(I)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 737
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v4, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 739
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v11, v11, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    iget-object v12, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v12}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getCallId()I

    move-result v12

    const/16 v13, 0xb

    invoke-interface {v4, v11, v12, v13}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->triggerPsRedial(III)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 741
    const-string v2, "[ANY_STATE] TMO_E911 redial to IMS PDN success"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->quit()V

    .line 743
    return-void

    .line 756
    .end local v0    # "emergencyPdnConnected":Z
    :cond_4
    :goto_1
    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 747
    .restart local v0    # "emergencyPdnConnected":Z
    :cond_5
    const-string v2, "[ANY_STATE] TMO_E911 anonymous INVITE to same p-cscf"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$1000(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 749
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v1, :cond_6

    .line 750
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->notifyE911RegistrationFailed()V

    .line 752
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(I)V

    .line 753
    return-void

    .line 760
    .end local v0    # "emergencyPdnConnected":Z
    .end local v1    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_7
    :goto_2
    const-string v0, "[ANY_STATE] Tlte_911fail expired"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 762
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mTryingReceived:Z

    if-eqz v0, :cond_8

    .line 766
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v1, 0x11

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessage(II)V

    .line 772
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v0, v9, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(IJ)V

    .line 773
    return-void

    .line 777
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_b

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v8, :cond_b

    .line 778
    const-string v0, "[ANY_STATE] TMO_E911 EPDN setup fail before E1 expire, stop E1 Timer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttEmergencyCall(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 782
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ANY_STATE] TMO_E911 RTT, mRequstedStopPDN="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-eqz v0, :cond_a

    .line 784
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    goto :goto_3

    .line 787
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isRoaming(I)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isRegisteredOverLte(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 788
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 790
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getCallId()I

    move-result v3

    const/16 v4, 0xb

    invoke-interface {v0, v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->triggerPsRedial(III)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 792
    const-string v0, "[ANY_STATE] TMO_E911 stopEmergencyRegistration"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 794
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->quit()V

    .line 795
    return-void

    .line 799
    :cond_a
    :goto_3
    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->handleE911Fail()V

    .line 801
    return-void

    .line 804
    :cond_b
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->isEmergencyRegistered(I)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_d

    .line 805
    :cond_c
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 807
    :cond_d
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->handleE911Fail()V

    .line 808
    return-void

    .line 811
    :cond_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 812
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    .line 814
    .local v2, "errorCode":I
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/16 v10, 0x2bc

    const/16 v11, 0x12c

    if-ne v8, v9, :cond_f

    .line 815
    if-lt v2, v11, :cond_f

    if-ge v2, v10, :cond_f

    .line 816
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->handleE911Fail()V

    .line 817
    return-void

    .line 821
    :cond_f
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->TMOBILE:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_10

    iget-boolean v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v8, :cond_10

    .line 822
    const/16 v8, 0x193

    if-ne v2, v8, :cond_10

    .line 823
    const-string v4, "Disconnect Emergency PDN TMOBILE 403 error"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 825
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 826
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 827
    return-void

    .line 831
    :cond_10
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v8

    const/16 v9, 0x190

    if-eqz v8, :cond_12

    iget-boolean v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v8, :cond_12

    .line 833
    const/16 v8, 0x17c

    if-eq v2, v8, :cond_11

    if-lt v2, v9, :cond_12

    const/16 v8, 0x1f4

    if-ge v2, v8, :cond_12

    .line 834
    :cond_11
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 836
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 837
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 838
    return-void

    .line 842
    :cond_12
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v5

    const-string v8, "TEL"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v5, :cond_13

    .line 843
    if-lt v2, v9, :cond_13

    const/16 v5, 0x258

    if-ge v2, v5, :cond_13

    .line 844
    const-string v4, "Disconnect Emergency PDN Telstra 4XX, 5XX error"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 846
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 847
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 848
    return-void

    .line 852
    :cond_13
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v5

    if-eqz v5, :cond_14

    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v5, :cond_14

    .line 853
    const-string v4, "Disconnect Emergency PDN"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 855
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v1, v4, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 856
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 857
    return-void

    .line 860
    :cond_14
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_20

    .line 861
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] TMO_E911 errorCode="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", mRequstedStopPDN="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", E2 = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 863
    const/16 v7, 0xd0

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", E3 = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 864
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 861
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    if-eqz v5, :cond_15

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isRttEmergencyCall(I)Z

    move-result v5

    if-eqz v5, :cond_15

    .line 867
    iget-boolean v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v5, :cond_20

    .line 868
    const-string v5, "[ANY_STATE] TMO_E911 RTT, stopEmergencyRegistration"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 870
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 871
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 872
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v5, 0x1388

    invoke-virtual {v1, v4, v5, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 873
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 874
    return-void

    .line 877
    :cond_15
    if-lt v2, v11, :cond_16

    if-ge v2, v9, :cond_16

    .line 878
    const-string v3, "[ANY_STATE] TMO_E911 stop E2, E3 timer and CSFB"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 880
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    goto/16 :goto_4

    .line 881
    :cond_16
    if-lt v2, v9, :cond_20

    if-ge v2, v10, :cond_20

    .line 882
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v5

    if-eqz v5, :cond_18

    .line 883
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v6, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v5, v6}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->access$2400(Lcom/sec/internal/ims/volte2/ImsEmergencySession;I)Z

    move-result v5

    if-eqz v5, :cond_17

    .line 884
    const-string v3, "[ANY_STATE] TMO_E911 stop E2, E3 timer and CSFB"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 886
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    goto/16 :goto_4

    .line 888
    :cond_17
    const-string v4, "[ANY_STATE] TMO_E911 stop E2 timer and redial to next p-cscf"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    .line 891
    const/16 v1, 0x192

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 892
    .local v1, "result":Landroid/os/Message;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v4, v5, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->moveNextPcscf(ILandroid/os/Message;)V

    .line 893
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mNextPcscfChangedWorking:Z

    .line 894
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 895
    return-void

    .line 897
    .end local v1    # "result":Landroid/os/Message;
    :cond_18
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->hasMessages(I)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 898
    const-string v3, "[ANY_STATE] TMO_E911 stop E3 timer and CSFB"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->removeMessages(I)V

    goto/16 :goto_4

    .line 908
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    .end local v2    # "errorCode":I
    :cond_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 909
    .local v0, "ErrorMessage":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ANY_STATE] ErrorMessage "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_1a

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-nez v4, :cond_1a

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_1a

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_1a

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 911
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isTelstra()Z

    move-result v4

    if-nez v4, :cond_1a

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 912
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v4

    if-eqz v4, :cond_1b

    :cond_1a
    iget-boolean v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v4, :cond_1b

    .line 913
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 915
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 916
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 917
    return-void

    .line 920
    :cond_1b
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_1c

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->EE_ESN:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_1e

    :cond_1c
    iget-boolean v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    if-nez v4, :cond_1e

    .line 922
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v4

    .line 924
    .local v4, "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->getVoiceRegState(I)I

    move-result v5

    if-eqz v5, :cond_1d

    move v2, v3

    .line 926
    .local v2, "csOutOfService":Z
    :cond_1d
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v5, v5, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v5

    .line 927
    .local v5, "isEpdgConnected":Z
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v8

    .line 928
    .local v8, "isEcEpdgConnected":Z
    if-eqz v2, :cond_1e

    if-eqz v5, :cond_1e

    if-nez v8, :cond_1e

    .line 929
    const-string v9, "Disconnect Emergency PDN in LTE - No CS, Only Epdg"

    invoke-static {v1, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v9, v9, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 931
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 932
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 933
    return-void

    .line 936
    .end local v2    # "csOutOfService":Z
    .end local v4    # "pdnController":Lcom/sec/internal/ims/imsservice/PdnController;
    .end local v5    # "isEpdgConnected":Z
    .end local v8    # "isEcEpdgConnected":Z
    :cond_1e
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_20

    const-string v2, "RTP Timeout"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 937
    const-string v2, "Disconnect Emergency PDN for DCM."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 938
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget v2, v2, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopEmergencyRegistration(I)V

    .line 939
    iput-boolean v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mRequstedStopPDN:Z

    .line 940
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2, v6, v7}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_4

    .line 946
    .end local v0    # "ErrorMessage":Ljava/lang/String;
    :cond_1f
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_20

    .line 947
    const-string/jumbo v0, "reset mNextPcscfChangedWorking to false"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 948
    iput-boolean v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mNextPcscfChangedWorking:Z

    .line 956
    :cond_20
    :goto_4
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 957
    return-void
.end method
