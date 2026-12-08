.class Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReRegisteringState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 1750
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 1750
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 1753
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserAgent"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1754
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 1758
    const/4 v0, 0x1

    .line 1759
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x8

    const-string v3, "UserAgent"

    if-eq v1, v2, :cond_4

    const/16 v2, 0xa

    const-string v4, "]"

    const-string v5, "UserAgent["

    if-eq v1, v2, :cond_3

    const/16 v2, 0xd

    if-eq v1, v2, :cond_1

    const/16 v2, 0x1f

    if-eq v1, v2, :cond_0

    const/16 v2, 0x29

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2a

    if-eq v1, v2, :cond_0

    .line 1787
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 1782
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Defer event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1783
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$4100(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1784
    goto/16 :goto_0

    .line 1772
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " EVENT_DEREGISTERED_TIMEOUT"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1773
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1774
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x1

    sget-object v4, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    const/4 v5, 0x0

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onDeregistered(Lcom/sec/internal/ims/imsservice/UserAgent;ZLcom/sec/ims/util/SipError;I)V

    .line 1776
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1777
    goto :goto_0

    .line 1766
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " EVENT_REQUEST_DEREGISTER"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1767
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Defer EVENT_REQUEST_DEREGISTER"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1768
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$4000(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1769
    goto :goto_0

    .line 1761
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " EVENT_REGISTERD"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1762
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ReRegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1763
    nop

    .line 1791
    :goto_0
    return v0
.end method
