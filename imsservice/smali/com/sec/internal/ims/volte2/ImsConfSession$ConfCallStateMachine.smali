.class public Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;
.source "ImsConfSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsConfSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ConfCallStateMachine"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$EndingCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HeldCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HoldingCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$InCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;,
        Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;
    }
.end annotation


# static fields
.field public static final ON_CONFERENCE_CALL_TIMEOUT:I = 0x68

.field public static final ON_PARTICIPANT_ADDED:I = 0x65

.field public static final ON_PARTICIPANT_REMOVED:I = 0x66

.field public static final ON_PARTICIPANT_UPDATED:I = 0x67


# instance fields
.field private errorCode:I

.field private mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

.field private mPrevActiveSession:I

.field private mSentConfData:Z

.field protected mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/volte2/ImsConfSession;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 2
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsConfSession;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 90
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 91
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;Landroid/os/Looper;)V

    .line 85
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    .line 86
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 87
    iput v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mSentConfData:Z

    .line 92
    iput-object p0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 95
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ReadyToCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mReadyToCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ReadyToCall;

    .line 96
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$OutgoingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mOutgoingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$OutgoingCall;

    .line 97
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$AlertingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mAlertingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$AlertingCall;

    .line 98
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$InCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$InCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    .line 99
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HeldCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HeldCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mHeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HeldCall;

    .line 100
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$ResumingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mResumingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$ResumingCall;

    .line 101
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HoldingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$HoldingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mHoldingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$HoldingCall;

    .line 102
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$EndingCall;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine$EndingCall;-><init>(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    .line 103
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # I

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 78
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEstablished()V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;)Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 78
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 78
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # I

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    .line 78
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    return v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # I

    .line 78
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    return p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 78
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;
    .param p1, "x1"    # I

    .line 78
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    return p1
.end method

.method private addConferenceParticipant(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 841
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 843
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 845
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-boolean v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mIsExtendToConference:Z

    if-eqz v0, :cond_0

    .line 846
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    .local v0, "uris":[Ljava/lang/String;
    goto :goto_0

    .line 848
    .end local v0    # "uris":[Ljava/lang/String;
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 849
    .local v0, "addUri":Ljava/lang/String;
    const-string v1, "\\$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 852
    .local v0, "uris":[Ljava/lang/String;
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 853
    .local v3, "tempUri":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    const/4 v5, 0x0

    iget-object v6, v4, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-virtual {v4, v3, v5, v6}, Lcom/sec/internal/ims/volte2/ImsConfSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 854
    .local v4, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "addConferenceParticipant "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$400(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 856
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v6

    .line 857
    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    .line 856
    invoke-interface {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->addParticipantToNWayConferenceCall(ILjava/lang/String;)I

    move-result v5

    if-gez v5, :cond_1

    .line 858
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "addConferenceParticipant failed."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    return-void

    .line 852
    .end local v3    # "tempUri":Ljava/lang/String;
    .end local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 862
    .end local v0    # "uris":[Ljava/lang/String;
    :cond_2
    goto/16 :goto_2

    .line 863
    :cond_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 864
    .local v0, "callId":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    .line 865
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v1, :cond_4

    .line 866
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] ADD_PARTICIPANT: session not exist with callId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 869
    :cond_4
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->InCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v2, v3, :cond_5

    .line 870
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v2, v3, :cond_5

    .line 871
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[ANY_STATE] call to be added is neither InCall nor HeldCall."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 874
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 875
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v2, v3, :cond_6

    .line 876
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    .line 878
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v3

    .line 879
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getSessionId()I

    move-result v4

    .line 878
    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->addParticipantToNWayConferenceCall(II)I

    move-result v2

    if-gez v2, :cond_7

    .line 880
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "addConferenceParticipant: fail."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    .end local v0    # "callId":I
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_7
    :goto_2
    return-void
.end method

.method private checkParticipantCount()V
    .locals 4

    .line 1224
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Participants Count : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 1225
    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$2000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1224
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 1227
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 1228
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    goto :goto_0

    .line 1230
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_1

    .line 1232
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$2000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 1233
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 1236
    :cond_1
    :goto_0
    return-void
.end method

.method private onConferenceCallTimeout()V
    .locals 3

    .line 1239
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "onConferenceCallTimeout"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1241
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1242
    .local v1, "tempSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->terminate(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1243
    .end local v1    # "tempSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto :goto_0

    .line 1246
    :cond_0
    goto :goto_1

    .line 1244
    :catch_0
    move-exception v0

    .line 1245
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1248
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisSm:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->sendMessage(II)V

    .line 1249
    return-void
.end method

.method private onConferenceEnded()V
    .locals 4

    .line 1072
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mSentConfData:Z

    if-nez v0, :cond_0

    .line 1073
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1074
    .local v0, "confItem":Landroid/content/ContentValues;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PARN"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1075
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mContext:Landroid/content/Context;

    const-string v3, "PSCI"

    invoke-static {v1, v2, v3, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 1076
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mSentConfData:Z

    .line 1078
    .end local v0    # "confItem":Landroid/content/ContentValues;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1079
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1080
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v1, 0x68

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->removeMessages(I)V

    .line 1081
    return-void
.end method

.method private onConferenceEstablished()V
    .locals 1

    .line 1086
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->notifyOnConferenceEstablished()V

    .line 1088
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mInCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1089
    return-void
.end method

.method private onConferenceFailError(Landroid/os/Message;Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;)V
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "confUpdateCmd"    # Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 992
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 993
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 994
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    .line 996
    .local v1, "errorCode":I
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] onConferenceFailError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_10

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    .line 999
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v2

    const/4 v3, 0x6

    if-eq v2, v3, :cond_10

    .line 1004
    const/16 v2, 0x1e6

    const-string v3, "conf fail; resume session:: "

    const/16 v4, 0x25e

    const/16 v5, 0x193

    const/16 v6, 0x1e0

    const/16 v7, 0x1e7

    const/4 v8, 0x7

    if-eq v1, v2, :cond_8

    if-eq v1, v7, :cond_8

    if-eq v1, v6, :cond_8

    if-eq v1, v5, :cond_8

    const/16 v2, 0x1f7

    if-eq v1, v2, :cond_8

    const/16 v2, 0x190

    if-eq v1, v2, :cond_8

    if-ne v1, v4, :cond_0

    goto/16 :goto_2

    .line 1022
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "confUpdateCmd : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1024
    sget-object v2, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    const/16 v4, 0x1388

    if-eq p2, v2, :cond_7

    .line 1028
    const/16 v2, 0x320

    if-ne v1, v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_f

    .line 1029
    :cond_1
    const/16 v2, 0x1f4

    if-ne v1, v2, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->DLOG:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    :cond_2
    if-ne v1, v4, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TELIA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_5

    .line 1031
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v2

    .line 1032
    .local v2, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v2, :cond_4

    .line 1033
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", errorCode: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->resume()V

    .line 1038
    .end local v2    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_4
    goto :goto_1

    .line 1039
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mPhoneId:I

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSessionByState(ILcom/sec/internal/ims/volte2/ImsCallSession$STATE;)Ljava/util/List;

    move-result-object v2

    .line 1040
    .local v2, "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 1041
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "conf fail; terminate callsession; session::"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1042
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1041
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/volte2/ImsCallSession;->terminate(I)V

    .line 1040
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1047
    .end local v2    # "sessions":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/ImsCallSession;>;"
    .end local v3    # "i":I
    :cond_6
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v2, v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v2

    .line 1049
    .local v2, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-interface {v3, v4, v5, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 1052
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    .line 1053
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1054
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 1055
    .end local v2    # "reason":Lcom/sec/internal/ims/util/SipReason;
    goto/16 :goto_3

    .line 1057
    :cond_7
    if-lt v1, v4, :cond_f

    .line 1058
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    .line 1059
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1060
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->sendMessage(I)V

    goto :goto_3

    .line 1006
    :cond_8
    :goto_2
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget v9, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    invoke-interface {v2, v9}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->getSession(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v2

    .line 1007
    .local v2, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-eqz v2, :cond_9

    .line 1008
    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v9}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1009
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->resume()V

    .line 1011
    :cond_9
    if-eq v1, v7, :cond_a

    if-ne v1, v4, :cond_b

    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-nez v3, :cond_d

    :cond_b
    if-eq v1, v5, :cond_c

    if-ne v1, v6, :cond_e

    :cond_c
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->IDEA_INDIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_e

    .line 1012
    :cond_d
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v3

    .line 1014
    .local v3, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v5

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v6}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v6

    invoke-interface {v4, v5, v6, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 1017
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    .line 1018
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 1019
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 1021
    .end local v2    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v3    # "reason":Lcom/sec/internal/ims/util/SipReason;
    :cond_e
    nop

    .line 1064
    :cond_f
    :goto_3
    const/4 v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mPrevActiveSession:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1067
    goto :goto_4

    .line 1065
    :catch_0
    move-exception v2

    .line 1066
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1069
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_10
    :goto_4
    return-void
.end method

.method private onConferenceParticipantAdded(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 921
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 922
    .local v0, "updatedList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;

    .line 923
    .local v2, "p":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getSessionId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1800(Lcom/sec/internal/ims/volte2/ImsConfSession;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 925
    .local v3, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 926
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] already added participantId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 927
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 926
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    goto :goto_0

    .line 931
    :cond_0
    if-nez v3, :cond_1

    .line 932
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] ON_PARTICIPANT_ADDED: session not exist with sessionId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 934
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getSessionId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 932
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 936
    :cond_1
    const/4 v4, 0x2

    .line 937
    .local v4, "participantstatus":I
    iget-boolean v5, v3, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRemoteHeld:Z

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 938
    const/4 v4, 0x6

    .line 940
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[ANY_STATE] participant status="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyParticipantAdded(I)V

    .line 942
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v6

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v7}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onConferenceParticipantAdded(ILjava/lang/String;)V

    .line 943
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 944
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 945
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 946
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 945
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 947
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[ANY_STATE] participant added - sessionId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getSessionId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " participantId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 948
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 947
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 950
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_3

    .line 951
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[ANY_STATE] all participant add success!"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mThisConfSm:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;

    const/16 v6, 0x68

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->removeMessages(I)V

    .line 955
    .end local v2    # "p":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    .end local v3    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v4    # "participantstatus":I
    :cond_3
    :goto_1
    goto/16 :goto_0

    .line 956
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 957
    return-void
.end method

.method private onConferenceParticipantRemoved(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 960
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 961
    .local v0, "updatedList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;

    .line 962
    .local v2, "p":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 964
    .local v3, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    if-nez v3, :cond_0

    .line 965
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] ON_PARTICIPANT_REMOVED: participant not exist. participantId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 965
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 970
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyParticipantRemoved(I)V

    .line 971
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v4, v4, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v5

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onConferenceParticipantRemoved(ILjava/lang/String;)V

    .line 972
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 973
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[ANY_STATE] partcitipant removed - sessionId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 975
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getSessionId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " participantId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 976
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 974
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    .end local v2    # "p":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    .end local v3    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :goto_1
    goto/16 :goto_0

    .line 980
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->UNKNOWN:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 981
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->checkParticipantCount()V

    .line 982
    return-void
.end method

.method private onConferenceParticipantUpdated(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 985
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 986
    .local v0, "updatedList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;>;"
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->updateConferenceParticipants(Ljava/util/List;)V

    .line 987
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->checkParticipantCount()V

    .line 988
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[ANY_STATE] participant list updated "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    return-void
.end method

.method private participantStatus(I)Ljava/lang/String;
    .locals 1
    .param p1, "status"    # I

    .line 1252
    packed-switch p1, :pswitch_data_0

    .line 1266
    const-string v0, "UNKNOWN"

    return-object v0

    .line 1264
    :pswitch_0
    const-string v0, "ON-HOLD"

    return-object v0

    .line 1262
    :pswitch_1
    const-string v0, "ALERTING"

    return-object v0

    .line 1260
    :pswitch_2
    const-string v0, "NON_ACTIVE"

    return-object v0

    .line 1258
    :pswitch_3
    const-string v0, "REMOVING"

    return-object v0

    .line 1256
    :pswitch_4
    const-string v0, "ACTIVE"

    return-object v0

    .line 1254
    :pswitch_5
    const-string v0, "INVITING"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private removeConferenceParticipant(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 888
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->REMOVE_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 890
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 891
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KOR operator do not support remove participant"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    return-void

    .line 895
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 896
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 897
    .local v0, "removeUri":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    const/4 v2, 0x0

    iget-object v3, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->buildUri(Ljava/lang/String;Ljava/lang/String;I)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 898
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "removeConferenceParticipant "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v3

    .line 900
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 899
    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->removeParticipantFromNWayConferenceCall(ILjava/lang/String;)I

    move-result v2

    if-gez v2, :cond_1

    .line 901
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "removeConferenceParticipant failed."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 903
    .end local v0    # "removeUri":Ljava/lang/String;
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    goto :goto_0

    .line 904
    :cond_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 905
    .local v0, "callId":I
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1700(Lcom/sec/internal/ims/volte2/ImsConfSession;I)I

    move-result v1

    .line 907
    .local v1, "participantId":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    .line 908
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ANY_STATE] REMOVE_PARTICIPANT: session not exist with callId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 912
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    .line 913
    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v3

    .line 912
    invoke-interface {v2, v3, v1}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->removeParticipantFromNWayConferenceCall(II)I

    move-result v2

    if-gez v2, :cond_4

    .line 914
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "removeConferenceParticipant: fail."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    .end local v0    # "callId":I
    .end local v1    # "participantId":I
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method protected notifyParticipantAdded(I)V
    .locals 4
    .param p1, "participantId"    # I

    .line 1092
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1094
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1095
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 1098
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onParticipantAdded(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1101
    goto :goto_1

    .line 1099
    :catch_0
    move-exception v3

    .line 1100
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1094
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1104
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1105
    return-void
.end method

.method protected notifyParticipantRemoved(I)V
    .locals 4
    .param p1, "participantId"    # I

    .line 1108
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1110
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1111
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 1114
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    invoke-interface {v2, p1}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onParticipantRemoved(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1117
    goto :goto_1

    .line 1115
    :catch_0
    move-exception v3

    .line 1116
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1110
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1120
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1121
    return-void
.end method

.method protected notifyParticipantsUpdated([Ljava/lang/String;[I)V
    .locals 4
    .param p1, "list"    # [Ljava/lang/String;
    .param p2, "status"    # [I

    .line 1124
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1126
    .local v0, "length":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 1127
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 1130
    .local v2, "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v3

    invoke-interface {v2, v3, p1, p2}, Lcom/sec/ims/volte2/IImsCallSessionEventListener;->onParticipantUpdated(I[Ljava/lang/String;[I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1133
    goto :goto_1

    .line 1131
    :catch_0
    move-exception v3

    .line 1132
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1126
    .end local v2    # "listener":Lcom/sec/ims/volte2/IImsCallSessionEventListener;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1136
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1137
    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 752
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ANY_STATE] unhandledMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    const/4 v2, 0x3

    if-eq v0, v2, :cond_7

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/16 v1, 0x35

    if-eq v0, v1, :cond_1

    const/16 v1, 0x36

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    .line 836
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    goto/16 :goto_3

    .line 832
    :pswitch_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceCallTimeout()V

    .line 833
    goto/16 :goto_3

    .line 771
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceParticipantUpdated(Landroid/os/Message;)V

    .line 772
    goto/16 :goto_3

    .line 767
    :pswitch_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceParticipantRemoved(Landroid/os/Message;)V

    .line 768
    goto/16 :goto_3

    .line 763
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceParticipantAdded(Landroid/os/Message;)V

    .line 764
    goto/16 :goto_3

    .line 759
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->removeConferenceParticipant(Landroid/os/Message;)V

    .line 760
    goto/16 :goto_3

    .line 755
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->addConferenceParticipant(Landroid/os/Message;)V

    .line 756
    goto/16 :goto_3

    .line 802
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 803
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/SipError;

    .line 804
    .local v0, "err":Lcom/sec/ims/util/SipError;
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    .line 805
    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v2

    .line 806
    .local v2, "errorMessage":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[ANY_STATE] conference error code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": errorMessage "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ConfUpdateCmd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    .line 808
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 806
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    sget-object v4, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->ADD_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_4

    .line 810
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v3

    if-ne v3, v1, :cond_3

    .line 811
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Participant add fail, clear list"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 815
    :cond_3
    const/16 v1, 0x451

    invoke-virtual {p0, v1, v2, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    goto :goto_0

    .line 819
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    sget-object v3, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;->REMOVE_PARTICIPANT:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    if-ne v1, v3, :cond_5

    .line 820
    const/16 v1, 0x452

    invoke-virtual {p0, v1, v2, v5}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyOnError(ILjava/lang/String;I)V

    .line 825
    :cond_5
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mConfUpdateCmd:Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceFailError(Landroid/os/Message;Lcom/sec/internal/ims/volte2/ImsConfSession$ConfUpdateCmd;)V

    .line 826
    .end local v0    # "err":Lcom/sec/ims/util/SipError;
    .end local v2    # "errorMessage":Ljava/lang/String;
    goto/16 :goto_3

    .line 827
    :cond_6
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 829
    goto :goto_3

    .line 780
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_9

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ANY_STATE] Conference call ended before merge request is not completed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$600(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x7

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 785
    .local v1, "participants":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :try_start_0
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->terminate(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 787
    goto :goto_2

    .line 786
    :catch_0
    move-exception v2

    .line 788
    .end local v1    # "participants":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :goto_2
    goto :goto_1

    .line 790
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSipReasonFromUserReason(I)Lcom/sec/internal/ims/util/SipReason;

    move-result-object v0

    .line 791
    .local v0, "reason":Lcom/sec/internal/ims/util/SipReason;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/ImsConfSession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v3

    invoke-interface {v1, v2, v3, v0}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->endCall(IILcom/sec/internal/ims/util/SipReason;)I

    .line 793
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    .line 794
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->mEndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$EndingCall;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 795
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 796
    .end local v0    # "reason":Lcom/sec/internal/ims/util/SipReason;
    goto :goto_3

    .line 797
    :cond_9
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 799
    goto :goto_3

    .line 775
    :cond_a
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->onConferenceEnded()V

    .line 776
    invoke-super {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->unhandledMessage(Landroid/os/Message;)V

    .line 777
    nop

    .line 838
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected updateConferenceParticipants(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;",
            ">;)V"
        }
    .end annotation

    .line 1140
    .local p1, "updatedList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    const-string v1, " status "

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x2

    if-ne v0, v2, :cond_5

    .line 1141
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;

    .line 1142
    .local v2, "user":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 1143
    .local v5, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v6

    .line 1144
    .local v6, "participant":Ljava/lang/String;
    :goto_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v7

    .line 1145
    .local v7, "participantId":I
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantStatus()I

    move-result v8

    .line 1146
    .local v8, "status":I
    iget-object v9, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v9}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 1147
    .local v9, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "updateConferenceParticipants: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1148
    invoke-direct {p0, v8}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->participantStatus(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1147
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    if-eqz v9, :cond_3

    .line 1151
    if-ne v8, v3, :cond_1

    .line 1152
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "old participant in non-active state. remove it."

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1153
    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1152
    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1154
    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v10

    invoke-virtual {p0, v10}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyParticipantRemoved(I)V

    .line 1155
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v10, v10, Lcom/sec/internal/ims/volte2/ImsConfSession;->mModule:Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-virtual {v11}, Lcom/sec/internal/ims/volte2/ImsConfSession;->getSessionId()I

    move-result v11

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Lcom/sec/internal/ims/volte2/IVolteServiceModule;->onConferenceParticipantRemoved(ILjava/lang/String;)V

    .line 1156
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1200(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1157
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 1159
    :cond_1
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    .line 1160
    .local v10, "prevStatus":Ljava/lang/Integer;
    iget-object v11, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v11}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v11

    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v11, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1161
    const/4 v11, 0x0

    const/4 v12, 0x6

    if-ne v8, v12, :cond_2

    .line 1162
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-eq v13, v12, :cond_2

    .line 1163
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    iget-object v13, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    if-eq v12, v13, :cond_3

    .line 1164
    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v12

    invoke-virtual {p0, v12, v11}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyConfParticipantOnHeld(IZ)V

    goto :goto_2

    .line 1166
    :cond_2
    if-ne v8, v4, :cond_3

    .line 1167
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-eq v12, v4, :cond_3

    .line 1168
    sget-object v12, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    iget-object v13, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v13, v13, Lcom/sec/internal/ims/volte2/ImsConfSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    if-eq v12, v13, :cond_3

    .line 1169
    invoke-virtual {v9}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallId()I

    move-result v12

    invoke-virtual {p0, v12, v11}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyConfParticipanOnResumed(IZ)V

    .line 1174
    .end local v10    # "prevStatus":Ljava/lang/Integer;
    :cond_3
    :goto_2
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "updateConferenceParticipants: new participant."

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1175
    .end local v2    # "user":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    .end local v5    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v6    # "participant":Ljava/lang/String;
    .end local v7    # "participantId":I
    .end local v8    # "status":I
    .end local v9    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    goto/16 :goto_0

    :cond_4
    goto/16 :goto_8

    .line 1176
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsConfSession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceType()I

    move-result v0

    if-ne v0, v4, :cond_d

    .line 1177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1178
    .local v0, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1180
    .local v2, "statusList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;

    .line 1181
    .local v5, "user":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 1182
    .local v6, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_6
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getUri()Ljava/lang/String;

    move-result-object v7

    .line 1183
    .local v7, "participant":Ljava/lang/String;
    :goto_4
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantId()I

    move-result v8

    .line 1184
    .local v8, "participantId":I
    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;->getParticipantStatus()I

    move-result v9

    .line 1186
    .local v9, "status":I
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1187
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->participantStatus(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1186
    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1189
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$1900(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1190
    if-ne v9, v3, :cond_7

    .line 1191
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "old participant in non-active state. remove it. "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1192
    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1191
    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$2000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1196
    :cond_7
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$2000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1200
    :goto_5
    if-ne v9, v3, :cond_9

    iget v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    const/16 v11, 0x25e

    if-eq v10, v11, :cond_8

    const/16 v11, 0x198

    if-ne v10, v11, :cond_9

    .line 1202
    :cond_8
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1203
    iget-object v10, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->this$0:Lcom/sec/internal/ims/volte2/ImsConfSession;

    invoke-static {v10}, Lcom/sec/internal/ims/volte2/ImsConfSession;->access$000(Lcom/sec/internal/ims/volte2/ImsConfSession;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "participant / errorCode : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1205
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1207
    :cond_9
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1208
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1210
    .end local v5    # "user":Lcom/sec/internal/ims/volte2/data/CallStateEvent$ParticipantUser;
    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "participant":Ljava/lang/String;
    .end local v8    # "participantId":I
    .end local v9    # "status":I
    :goto_6
    goto/16 :goto_3

    .line 1211
    :cond_a
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->errorCode:I

    .line 1212
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 1213
    .local v1, "list":[Ljava/lang/String;
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [I

    .line 1214
    .local v3, "status":[I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_c

    .line 1215
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_b

    .line 1216
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v3, v4

    .line 1214
    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 1219
    .end local v4    # "i":I
    :cond_c
    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/volte2/ImsConfSession$ConfCallStateMachine;->notifyParticipantsUpdated([Ljava/lang/String;[I)V

    .line 1221
    .end local v0    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v1    # "list":[Ljava/lang/String;
    .end local v2    # "statusList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .end local v3    # "status":[I
    :cond_d
    :goto_8
    return-void
.end method
