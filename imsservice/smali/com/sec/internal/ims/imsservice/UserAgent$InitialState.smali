.class Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 965
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 965
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 968
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$600(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " enter."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UserAgent"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$102(Lcom/sec/internal/ims/imsservice/UserAgent;I)I

    .line 970
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 974
    const/4 v0, 0x1

    .line 975
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v1, v2, :cond_a

    const/4 v2, 0x3

    const-string v4, "]"

    const-string v5, "UserAgent["

    const-string v6, "UserAgent"

    if-eq v1, v3, :cond_4

    if-eq v1, v2, :cond_3

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_0

    .line 1037
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". current state is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1038
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1037
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1039
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 1031
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " received in  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1032
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1600(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " This shouldn\'t be handled here - defer"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1031
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1033
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1700(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1034
    goto/16 :goto_1

    .line 1026
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deleteUA(ILandroid/os/Message;)V

    .line 1027
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1028
    goto/16 :goto_1

    .line 1022
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1400(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1023
    goto/16 :goto_1

    .line 1017
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    const-string/jumbo v2, "retry UA creation..."

    invoke-static {v6, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1018
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->create()I

    .line 1019
    goto/16 :goto_1

    .line 981
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 982
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 983
    .local v3, "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    iget-object v7, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_9

    if-eqz v3, :cond_9

    .line 984
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UA created. handle "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->handle()J

    move-result-wide v7

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " result "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 985
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->result()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " reason "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->reason()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 984
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->result()I

    move-result v4

    if-nez v4, :cond_7

    .line 987
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->handle()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$102(Lcom/sec/internal/ims/imsservice/UserAgent;I)I

    .line 989
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$900(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isUicclessEmergency()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 990
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    const-string v4, "No need for emergency registration. Move to EmergencyState."

    invoke-static {v6, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 993
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1000(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1100(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 995
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1200(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1300(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/util/IState;)V

    .line 998
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    new-instance v5, Lcom/sec/internal/ims/imsservice/UserAgent$EventListener;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/imsservice/UserAgent$EventListener;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    invoke-interface {v2, v4, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->registerUaListener(ILcom/sec/internal/ims/imsservice/handler/secims/StackEventListener;)V

    .line 1000
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 1001
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onCreated(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1003
    :cond_6
    return v0

    .line 1004
    :cond_7
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->reason()I

    move-result v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_9

    .line 1005
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    const-string v4, "create() failed. notify with null agent"

    invoke-static {v6, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1006
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 1007
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onCreated(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    .line 1009
    :cond_8
    return v0

    .line 1012
    :cond_9
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    const-string v5, "create() failed. retry 3 seconds later "

    invoke-static {v6, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1013
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const-wide/16 v5, 0xbb8

    invoke-virtual {v4, v2, v5, v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendMessageDelayed(IJ)V

    .line 1014
    goto :goto_1

    .line 977
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v3    # "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$700(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$InitialState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->createUA(Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;Landroid/os/Message;)V

    .line 978
    nop

    .line 1043
    :goto_1
    return v0
.end method
