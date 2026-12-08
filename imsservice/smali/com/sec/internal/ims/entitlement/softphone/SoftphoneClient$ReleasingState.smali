.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReleasingState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 3117
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 3117
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 3120
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$10400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 3121
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 3125
    const/4 v0, 0x1

    .line 3126
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$10500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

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

    .line 3127
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    if-eqz v1, :cond_6

    const/4 v3, 0x5

    const/16 v4, 0x69

    if-eq v1, v3, :cond_5

    if-eq v1, v4, :cond_4

    const/16 v3, 0x3f9

    if-eq v1, v3, :cond_3

    const/16 v2, 0x40a

    if-eq v1, v2, :cond_2

    const/16 v3, 0x12

    if-eq v1, v3, :cond_1

    const/16 v3, 0x13

    if-eq v1, v3, :cond_0

    .line 3178
    const/4 v0, 0x0

    goto/16 :goto_0

    .line 3142
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 3143
    .local v1, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v4, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v3, v2, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    .line 3144
    .local v2, "onComplete":Landroid/os/Message;
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 3145
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 3146
    goto :goto_0

    .line 3174
    .end local v1    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v2    # "onComplete":Landroid/os/Message;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 3175
    goto :goto_0

    .line 3158
    :cond_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 3159
    .local v1, "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v2, Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;

    const/16 v3, 0xc8

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;

    .line 3162
    .local v2, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    .line 3163
    .local v3, "data":Landroid/os/Bundle;
    const-string v4, "nonce"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3164
    .local v4, "nonce":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, p1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v2, v6, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;ILjava/lang/String;)V

    .line 3165
    goto :goto_0

    .line 3169
    .end local v1    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v2    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;
    .end local v3    # "data":Landroid/os/Bundle;
    .end local v4    # "nonce":Ljava/lang/String;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v3

    aget-wide v3, v3, v2

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 3170
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Ljava/lang/String;)V

    .line 3171
    goto :goto_0

    .line 3149
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 3150
    .restart local v1    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v2, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    const/16 v3, 0xcc

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    .line 3153
    .local v2, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$9400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;I)V

    .line 3154
    goto :goto_0

    .line 3136
    .end local v1    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v2    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    :cond_5
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 3137
    .local v1, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v3, p1, Landroid/os/Message;->arg1:I

    iget v5, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v4, v3, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 3138
    goto :goto_0

    .line 3129
    .end local v1    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_6
    new-instance v1, Lcom/sec/vsim/attsoftphone/data/GeneralNotify;

    const-string v3, "Logout is in progress. Please try again later."

    invoke-direct {v1, v2, v2, v3}, Lcom/sec/vsim/attsoftphone/data/GeneralNotify;-><init>(IZLjava/lang/String;)V

    .line 3131
    .local v1, "noti":Lcom/sec/vsim/attsoftphone/data/GeneralNotify;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReleasingState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$10600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/vsim/attsoftphone/data/GeneralNotify;)V

    .line 3132
    nop

    .line 3182
    .end local v1    # "noti":Lcom/sec/vsim/attsoftphone/data/GeneralNotify;
    :goto_0
    return v0
.end method
