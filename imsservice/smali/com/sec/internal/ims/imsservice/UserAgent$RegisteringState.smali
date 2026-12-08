.class Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;
.super Lcom/sec/internal/ims/util/State;
.source "UserAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/UserAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RegisteringState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0

    .line 1166
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/UserAgent$1;

    .line 1166
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 1169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2500(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/util/IState;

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

    .line 1170
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 1174
    const/4 v0, 0x1

    .line 1175
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_c

    const/16 v2, 0xa

    const-string v3, "]"

    const-string v4, "UserAgent["

    if-eq v1, v2, :cond_b

    const/16 v2, 0x26

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v1, v2, :cond_9

    const/16 v2, 0x29

    if-eq v1, v2, :cond_8

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_6

    const/16 v2, 0x2e

    const/4 v5, 0x2

    if-eq v1, v2, :cond_5

    const/16 v2, 0x384

    if-eq v1, v2, :cond_4

    const/4 v2, 0x7

    if-eq v1, v2, :cond_3

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    const/16 v2, 0xc

    if-eq v1, v2, :cond_1

    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    .line 1245
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 1200
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_DELETE_UA"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 1202
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-interface {v1, v2, v3, v5}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onRegistrationError(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;I)V

    goto/16 :goto_0

    .line 1240
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Defer event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1241
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2700(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1242
    goto/16 :goto_0

    .line 1208
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->REGISTERED:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1209
    goto/16 :goto_0

    .line 1177
    :cond_3
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 1178
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_d

    .line 1179
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "register() failed. retry in 3 seconds."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1180
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x6

    const-wide/16 v4, 0xbb8

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendMessageDelayed(IJ)V

    .line 1181
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v3, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->READY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    goto/16 :goto_0

    .line 1212
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[Registering] emergency registration failed. move on to emergency state."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1215
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1216
    goto/16 :goto_0

    .line 1232
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " EVENT_AKA_CHALLENGE_TIME_OUT"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UserAgent"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1233
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 1234
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$300(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-interface {v1, v2, v3, v5}, Lcom/sec/internal/ims/imsservice/UserAgent$UaEventListener;->onRegistrationError(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/SipError;I)V

    goto/16 :goto_0

    .line 1193
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "EVENT_REQUEST_DEREGISTER_INTERNAL"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v6, :cond_7

    move v5, v6

    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/16 v4, 0xb

    .line 1195
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 1194
    invoke-interface {v1, v2, v5, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deregister(IZLandroid/os/Message;)V

    .line 1196
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1197
    goto/16 :goto_0

    .line 1228
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$2600(Lcom/sec/internal/ims/imsservice/UserAgent;Landroid/os/Message;)V

    .line 1229
    goto/16 :goto_0

    .line 1224
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v6, :cond_a

    move v5, v6

    :cond_a
    invoke-interface {v1, v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->networkSuspended(IZ)V

    .line 1225
    goto/16 :goto_0

    .line 1186
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " EVENT_REQUEST_DEREGISTER"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$200(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Defer EVENT_REQUEST_DEREGISTER"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1190
    goto :goto_0

    .line 1219
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$800(Lcom/sec/internal/ims/imsservice/UserAgent;)Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$100(Lcom/sec/internal/ims/imsservice/UserAgent;)I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/IStackIF;->deleteUA(ILandroid/os/Message;)V

    .line 1220
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/UserAgent$RegisteringState;->this$0:Lcom/sec/internal/ims/imsservice/UserAgent;

    sget-object v2, Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;->TERMINATING:Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->access$1500(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/internal/ims/imsservice/UserAgent$UserAgentState;)V

    .line 1221
    nop

    .line 1249
    :cond_d
    :goto_0
    return v0
.end method
