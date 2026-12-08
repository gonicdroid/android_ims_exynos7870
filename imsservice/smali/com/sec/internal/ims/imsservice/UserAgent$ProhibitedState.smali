.class Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProhibitedState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 2050
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 2050
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 2053
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserAgent"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2054
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 2058
    const/4 v0, 0x1

    .line 2059
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    .line 2062
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". current state is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$ProhibitedState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 2063
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$4600(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2062
    const-string v3, "UserAgent"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2064
    const/4 v0, 0x0

    .line 2068
    return v0
.end method
