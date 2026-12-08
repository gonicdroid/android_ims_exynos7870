.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AirplaneState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 3030
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 3030
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 3033
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$9700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 3036
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Ljava/lang/String;I)V

    .line 3037
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 3041
    const/4 v0, 0x1

    .line 3042
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$9800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", msg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 3043
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x5

    const/16 v3, 0x69

    if-eq v1, v2, :cond_4

    const/16 v2, 0x65

    if-eq v1, v2, :cond_3

    if-eq v1, v3, :cond_2

    const/16 v2, 0x3f9

    if-eq v1, v2, :cond_1

    const/16 v2, 0x408

    if-eq v1, v2, :cond_0

    .line 3076
    const/4 v0, 0x0

    goto :goto_0

    .line 3067
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v5

    const/4 v6, 0x0

    aget-wide v5, v5, v6

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;ZZIJI)V

    .line 3068
    goto :goto_0

    .line 3062
    :cond_1
    goto :goto_0

    .line 3051
    :cond_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 3052
    .local v1, "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v2, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    const/16 v3, 0xcc

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    .line 3055
    .local v2, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$9400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;I)V

    .line 3056
    goto :goto_0

    .line 3071
    .end local v1    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v2    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$9900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 3072
    const/4 v0, 0x0

    .line 3073
    goto :goto_0

    .line 3045
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 3046
    .local v1, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$AirplaneState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v4, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 3047
    nop

    .line 3080
    .end local v1    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :goto_0
    return v0
.end method
