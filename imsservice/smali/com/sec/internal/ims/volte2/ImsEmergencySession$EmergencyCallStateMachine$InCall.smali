.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;
.super Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "InCall"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    .line 678
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 681
    const-string v0, "ImsEmergencySession"

    const-string v1, "Enter [InCall]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 682
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->mThisEsm:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/16 v1, 0x12f

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3500(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;I)V

    .line 684
    invoke-super {p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine$InCall;->enter()V

    .line 687
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine$InCall;->this$1:Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;->access$3302(Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;Z)Z

    .line 688
    return-void
.end method
