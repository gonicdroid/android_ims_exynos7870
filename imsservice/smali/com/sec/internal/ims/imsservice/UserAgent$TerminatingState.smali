.class Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TerminatingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 1886
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 1886
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 1889
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserAgent"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1890
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 1894
    const/4 v0, 0x1

    .line 1895
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    const-string v3, "]"

    const-string v4, "UserAgent["

    const-string v5, "UserAgent"

    if-eq v1, v2, :cond_4

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    const/16 v2, 0xb

    if-eq v1, v2, :cond_0

    .line 1917
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 1902
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_DEREGISTERED"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1903
    goto/16 :goto_0

    .line 1913
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_REQUEST_DEREGISTER"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1914
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " UA is already being deregisted."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1915
    goto/16 :goto_0

    .line 1906
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    .line 1907
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->unRegisterUaListener(I)V

    .line 1909
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_UA_DELETED"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1910
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->INITIAL:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1911
    goto :goto_0

    .line 1897
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " EVENT_DELETE_UA"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1898
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$TerminatingState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " UA is already being deleted."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1899
    nop

    .line 1921
    :goto_0
    return v0
.end method
