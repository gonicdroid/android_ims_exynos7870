.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 2558
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 2558
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 2561
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v0, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$3800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " enter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2562
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 2566
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    .line 2567
    .local v2, "retVal":Z
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "state: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$3900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", msg: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2568
    iget v3, v1, Landroid/os/Message;->what:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_1d

    const/4 v5, 0x2

    if-eq v3, v5, :cond_1c

    const/4 v5, 0x3

    if-eq v3, v5, :cond_1b

    const/4 v6, 0x4

    const/4 v7, 0x0

    if-eq v3, v6, :cond_1a

    const/4 v6, 0x6

    if-eq v3, v6, :cond_19

    const/4 v8, 0x7

    if-eq v3, v8, :cond_18

    const/16 v8, 0x8

    if-eq v3, v8, :cond_17

    const/16 v8, 0x9

    if-eq v3, v8, :cond_16

    const/16 v8, 0xa

    const/16 v9, 0x3f2

    if-eq v3, v8, :cond_15

    const/16 v8, 0xb

    const/16 v10, 0x3f3

    if-eq v3, v8, :cond_14

    const/16 v8, 0xf

    const-string v11, "attempt"

    if-eq v3, v8, :cond_13

    const/16 v8, 0x3f7

    const/16 v12, 0xc8

    if-eq v3, v8, :cond_11

    const/16 v8, 0x3fc

    if-eq v3, v8, :cond_10

    const/16 v8, 0x3fe

    if-eq v3, v8, :cond_f

    const/16 v8, 0x12

    if-eq v3, v8, :cond_e

    const/16 v8, 0x13

    const/16 v13, 0x40a

    if-eq v3, v8, :cond_d

    if-eq v3, v9, :cond_c

    if-eq v3, v10, :cond_b

    const/16 v8, 0x3f9

    if-eq v3, v8, :cond_a

    const/16 v8, 0x3fa

    if-eq v3, v8, :cond_9

    const/16 v8, 0x400

    if-eq v3, v8, :cond_8

    const/16 v8, 0x401

    if-eq v3, v8, :cond_7

    const/16 v8, 0x406

    if-eq v3, v8, :cond_6

    const/16 v8, 0x407

    if-eq v3, v8, :cond_5

    const/16 v8, 0x409

    if-eq v3, v8, :cond_4

    if-eq v3, v13, :cond_3

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    .line 2822
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected event "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", current state is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2823
    invoke-static {v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", current status is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    .line 2824
    invoke-static {v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2822
    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2825
    const/4 v2, 0x0

    goto/16 :goto_2

    .line 2734
    :pswitch_0
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2740
    .local v3, "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v4

    .line 2741
    .local v4, "xml":Ljava/lang/String;
    if-eqz v4, :cond_0

    .line 2742
    const-string v5, "<cp:conditions></cp:conditions>"

    const-string v6, "<cp:conditions><ss:unconditional/></cp:conditions>"

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 2744
    :cond_0
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->setDataString(Ljava/lang/String;)V

    .line 2745
    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/CallForwardingResponse;

    invoke-static {v3, v5, v12, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/softphone/responses/CallForwardingResponse;

    .line 2749
    .local v5, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/CallForwardingResponse;
    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v7, v1, Landroid/os/Message;->arg1:I

    invoke-static {v6, v5, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/CallForwardingResponse;I)V

    .line 2750
    goto/16 :goto_2

    .line 2725
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "xml":Ljava/lang/String;
    .end local v5    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/CallForwardingResponse;
    :pswitch_1
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2726
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/CallWaitingResponse;

    invoke-static {v3, v4, v12, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseXmlResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;IZ)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/CallWaitingResponse;

    .line 2730
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/CallWaitingResponse;
    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5000(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/CallWaitingResponse;I)V

    .line 2731
    goto/16 :goto_2

    .line 2705
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/CallWaitingResponse;
    :pswitch_2
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2706
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddAddressResponse;

    invoke-static {v3, v4, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddAddressResponse;

    .line 2709
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AddAddressResponse;
    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v5, v4, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->processAddE911AddressResponse(Lcom/sec/internal/ims/entitlement/softphone/responses/AddAddressResponse;II)V

    .line 2710
    goto/16 :goto_2

    .line 2693
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AddAddressResponse;
    :pswitch_3
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2694
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;

    const/16 v6, 0xc9

    invoke-static {v3, v4, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;

    .line 2697
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;
    iget v6, v1, Landroid/os/Message;->arg1:I

    iput v6, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;->mTransactionId:I

    .line 2698
    iget v6, v1, Landroid/os/Message;->arg2:I

    iput v6, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;->mAddressId:I

    .line 2699
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    .line 2700
    .local v6, "data":Landroid/os/Bundle;
    const-string v8, "confirmed"

    invoke-virtual {v6, v8, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;->mConfirmed:Z

    .line 2701
    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const-string/jumbo v8, "retry_count"

    invoke-virtual {v6, v8, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;I)V

    .line 2702
    goto/16 :goto_2

    .line 2667
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AddressValidationResponse;
    .end local v6    # "data":Landroid/os/Bundle;
    :pswitch_4
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2668
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;

    invoke-static {v3, v5, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;

    .line 2671
    .local v5, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v8

    .line 2672
    .local v8, "data":Landroid/os/Bundle;
    iget-object v12, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v14, 0x1

    iget v15, v1, Landroid/os/Message;->arg1:I

    iget v9, v1, Landroid/os/Message;->arg2:I

    if-ne v9, v4, :cond_1

    move/from16 v16, v4

    goto :goto_0

    :cond_1
    move/from16 v16, v7

    .line 2673
    :goto_0
    invoke-virtual {v8, v11, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v17

    .line 2672
    move-object v13, v5

    invoke-static/range {v12 .. v17}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;ZIZI)V

    .line 2674
    goto/16 :goto_2

    .line 2685
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v5    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;
    .end local v8    # "data":Landroid/os/Bundle;
    :pswitch_5
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2686
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    const/16 v5, 0xcc

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    .line 2689
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;I)V

    .line 2690
    goto/16 :goto_2

    .line 2677
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    :pswitch_6
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2678
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/TermsAndConditionsResponse;

    invoke-static {v3, v4, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/TermsAndConditionsResponse;

    .line 2681
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/TermsAndConditionsResponse;
    iget-object v5, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, v1, Landroid/os/Message;->arg1:I

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/TermsAndConditionsResponse;I)V

    .line 2682
    goto/16 :goto_2

    .line 2657
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/TermsAndConditionsResponse;
    :pswitch_7
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2658
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;

    invoke-static {v3, v5, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;

    .line 2661
    .restart local v5    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v8

    .line 2662
    .restart local v8    # "data":Landroid/os/Bundle;
    iget-object v12, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v14, 0x0

    iget v15, v1, Landroid/os/Message;->arg1:I

    iget v9, v1, Landroid/os/Message;->arg2:I

    if-ne v9, v4, :cond_2

    move/from16 v16, v4

    goto :goto_1

    :cond_2
    move/from16 v16, v7

    .line 2663
    :goto_1
    invoke-virtual {v8, v11, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v17

    .line 2662
    move-object v13, v5

    invoke-static/range {v12 .. v17}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;ZIZI)V

    .line 2664
    goto/16 :goto_2

    .line 2773
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v5    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/ImsNetworkIdentifiersResponse;
    .end local v8    # "data":Landroid/os/Bundle;
    :cond_3
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2774
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;

    invoke-static {v3, v4, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;

    .line 2777
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    .line 2778
    .local v5, "data":Landroid/os/Bundle;
    const-string v6, "nonce"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2779
    .local v6, "nonce":Ljava/lang/String;
    iget-object v7, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v8, v1, Landroid/os/Message;->arg1:I

    invoke-static {v7, v4, v8, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;ILjava/lang/String;)V

    .line 2780
    goto/16 :goto_2

    .line 2798
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AkaAuthenticationResponse;
    .end local v5    # "data":Landroid/os/Bundle;
    .end local v6    # "nonce":Ljava/lang/String;
    :cond_4
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6000(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2799
    goto/16 :goto_2

    .line 2810
    :cond_5
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2811
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2812
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2813
    goto/16 :goto_2

    .line 2793
    :cond_6
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2794
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2795
    goto/16 :goto_2

    .line 2816
    :cond_7
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2817
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2818
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2819
    goto/16 :goto_2

    .line 2804
    :cond_8
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2805
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2806
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$6400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2807
    goto/16 :goto_2

    .line 2788
    :cond_9
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$3400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 2789
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2790
    goto/16 :goto_2

    .line 2783
    :cond_a
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v4, v4, v7

    invoke-static {v3, v7, v4, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJ)V

    .line 2784
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Ljava/lang/String;)V

    .line 2785
    goto/16 :goto_2

    .line 2763
    :cond_b
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2764
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    invoke-static {v3, v4, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    .line 2767
    .local v4, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    .line 2768
    .restart local v5    # "data":Landroid/os/Bundle;
    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v7, v1, Landroid/os/Message;->arg1:I

    .line 2769
    const-string v8, "communication-diversion"

    invoke-virtual {v5, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v8

    check-cast v8, Lcom/sec/vsim/attsoftphone/data/CallForwardingInfo;

    .line 2768
    invoke-static {v6, v4, v7, v8}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;ILcom/sec/vsim/attsoftphone/data/CallForwardingInfo;)V

    .line 2770
    goto/16 :goto_2

    .line 2753
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    .end local v5    # "data":Landroid/os/Bundle;
    :cond_c
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2754
    .restart local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const-class v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    invoke-static {v3, v4, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;

    .line 2757
    .restart local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    .line 2758
    .restart local v5    # "data":Landroid/os/Bundle;
    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v7, v1, Landroid/os/Message;->arg1:I

    .line 2759
    const-string v8, "communication-waiting"

    invoke-virtual {v5, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v8

    check-cast v8, Lcom/sec/vsim/attsoftphone/data/CallWaitingInfo;

    .line 2758
    invoke-static {v6, v4, v7, v8}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$5200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;ILcom/sec/vsim/attsoftphone/data/CallWaitingInfo;)V

    .line 2760
    goto/16 :goto_2

    .line 2650
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/SoftphoneResponse;
    .end local v5    # "data":Landroid/os/Bundle;
    :cond_d
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2651
    .local v3, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget v6, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v13, v5, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 2652
    .local v4, "onComplete":Landroid/os/Message;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 2653
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2654
    goto/16 :goto_2

    .line 2646
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v4    # "onComplete":Landroid/os/Message;
    :cond_e
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    .line 2647
    goto/16 :goto_2

    .line 2641
    :cond_f
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v4, "defer sendSMS request"

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2642
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4300(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Landroid/os/Message;)V

    .line 2643
    goto/16 :goto_2

    .line 2636
    :cond_10
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v3, v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v4, "defer obtainPdCookies request"

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2637
    iget-object v3, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4200(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Landroid/os/Message;)V

    .line 2638
    goto/16 :goto_2

    .line 2713
    :cond_11
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2714
    .local v3, "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    const/4 v4, -0x1

    .line 2715
    .local v4, "statusCode":I
    if-eqz v3, :cond_12

    .line 2716
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v4

    .line 2718
    :cond_12
    const-class v5, Lcom/sec/internal/ims/entitlement/softphone/responses/AccessTokenResponse;

    invoke-static {v3, v5, v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneResponseUtils;->parseJsonResponse(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/entitlement/softphone/responses/AccessTokenResponse;

    .line 2721
    .local v5, "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AccessTokenResponse;
    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v7, v1, Landroid/os/Message;->arg1:I

    iget v8, v1, Landroid/os/Message;->arg2:I

    invoke-static {v6, v5, v4, v7, v8}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/responses/AccessTokenResponse;III)V

    .line 2722
    goto/16 :goto_2

    .line 2605
    .end local v3    # "httpResponse":Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;
    .end local v4    # "statusCode":I
    .end local v5    # "response":Lcom/sec/internal/ims/entitlement/softphone/responses/AccessTokenResponse;
    :cond_13
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    .line 2606
    .local v3, "data":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    int-to-long v7, v7

    .line 2607
    invoke-virtual {v3, v11, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 2606
    invoke-static {v4, v6, v7, v8, v5}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2500(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;IJI)V

    .line 2608
    goto/16 :goto_2

    .line 2628
    .end local v3    # "data":Landroid/os/Bundle;
    :cond_14
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2629
    .local v3, "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget v6, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v10, v5, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 2630
    .local v4, "onComplete":Landroid/os/Message;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 2631
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2632
    goto/16 :goto_2

    .line 2621
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v4    # "onComplete":Landroid/os/Message;
    :cond_15
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2622
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget v5, v1, Landroid/os/Message;->arg1:I

    iget v6, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v9, v5, v6}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 2623
    .restart local v4    # "onComplete":Landroid/os/Message;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 2624
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2625
    goto/16 :goto_2

    .line 2616
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v4    # "onComplete":Landroid/os/Message;
    :cond_16
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2617
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x6d

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2618
    goto/16 :goto_2

    .line 2611
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_17
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2612
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x6c

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2613
    goto/16 :goto_2

    .line 2600
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_18
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2601
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x6b

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2602
    goto :goto_2

    .line 2593
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_19
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2594
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x6a

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 2595
    .restart local v4    # "onComplete":Landroid/os/Message;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 2596
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2597
    goto :goto_2

    .line 2579
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v4    # "onComplete":Landroid/os/Message;
    :cond_1a
    iget-object v6, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v3, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v4

    aget-wide v10, v4, v7

    iget v12, v1, Landroid/os/Message;->arg1:I

    move v7, v3

    invoke-static/range {v6 .. v12}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;ZZIJI)V

    .line 2580
    goto :goto_2

    .line 2588
    :cond_1b
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2589
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x67

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2590
    goto :goto_2

    .line 2583
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_1c
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2584
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x66

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2585
    goto :goto_2

    .line 2572
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    :cond_1d
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;

    .line 2573
    .restart local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    iget-object v4, v0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$ReadyState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/16 v5, 0x65

    iget v6, v1, Landroid/os/Message;->arg1:I

    iget v7, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    .line 2574
    .restart local v4    # "onComplete":Landroid/os/Message;
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 2575
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;->commit(Landroid/os/Message;)V

    .line 2576
    nop

    .line 2829
    .end local v3    # "txn":Lcom/sec/internal/ims/entitlement/softphone/SoftphoneHttpTransaction;
    .end local v4    # "onComplete":Landroid/os/Message;
    :goto_2
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x6a
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
