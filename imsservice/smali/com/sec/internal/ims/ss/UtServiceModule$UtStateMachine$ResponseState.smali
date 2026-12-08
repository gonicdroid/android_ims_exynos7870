.class public Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;
.super Lcom/sec/internal/ims/util/State;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResponseState"
.end annotation


# instance fields
.field mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 1
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 2479
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    .line 2480
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 2484
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "UtServiceModule"

    const-string v2, "Waiting Supplement response"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2485
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 2489
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ResponseState::ProcessMessage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2490
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const/16 v3, 0xc

    const/4 v4, 0x1

    if-eq v0, v1, :cond_10

    const/16 v5, 0x64

    const/16 v6, 0x198

    if-eq v0, v5, :cond_f

    const/4 v5, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    .line 2589
    :pswitch_0
    return v5

    .line 2566
    :pswitch_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->responseGetFromCache()V

    .line 2567
    goto/16 :goto_3

    .line 2580
    :pswitch_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2581
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2582
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v3, "Retry to send Request caused by data suspended"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2583
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2584
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2586
    :cond_1
    return v5

    .line 2570
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2571
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v3, v6, v5, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2572
    goto/16 :goto_3

    .line 2493
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2494
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v6, 0xc8

    if-eq v0, v6, :cond_c

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    .line 2495
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v6, 0xc9

    if-ne v0, v6, :cond_2

    goto/16 :goto_1

    .line 2509
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/16 v6, 0x194

    const/16 v7, 0x74

    if-ne v0, v6, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 2510
    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->supportSimservsRetry:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-eq v0, v7, :cond_3

    .line 2511
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2512
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2513
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v7, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2514
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2515
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    goto/16 :goto_3

    .line 2516
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    const/4 v8, -0x1

    const/16 v9, 0x19c

    if-ne v0, v9, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    if-ge v0, v1, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v10, 0x69

    const/16 v11, 0x67

    const/16 v12, 0x65

    if-eq v0, v12, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-eq v0, v11, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v10, :cond_8

    .line 2519
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "412 response code received - retrying request without cache"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2520
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2521
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4808(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    .line 2524
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/4 v1, 0x0

    if-eq v0, v12, :cond_7

    if-eq v0, v11, :cond_6

    if-eq v0, v10, :cond_5

    goto :goto_0

    .line 2534
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 2535
    iput-boolean v5, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    goto :goto_0

    .line 2530
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 2531
    iput-boolean v5, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 2532
    goto :goto_0

    .line 2526
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 2527
    iput-boolean v5, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 2528
    nop

    .line 2538
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2539
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    goto/16 :goto_3

    .line 2540
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    if-ne v0, v9, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    if-ge v0, v1, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v1, 0x73

    if-ne v0, v1, :cond_9

    .line 2542
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "412 response code received - retrying with updated resource"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2543
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2544
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4808(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    .line 2546
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2547
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    goto/16 :goto_3

    .line 2549
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v0

    if-ne v0, v6, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v0, v7, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 2550
    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2551
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2552
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2553
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$4602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2556
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isErrorMsgDisplay:Z

    if-eqz v0, :cond_b

    .line 2557
    new-instance v0, Lcom/sec/internal/ims/ss/UtXmlParse;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/UtXmlParse;-><init>()V

    .line 2558
    .local v0, "parse":Lcom/sec/internal/ims/ss/UtXmlParse;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseError(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2559
    .local v1, "errMsg":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v6

    invoke-virtual {v2, v3, v6, v5, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 2560
    .end local v0    # "parse":Lcom/sec/internal/ims/ss/UtXmlParse;
    .end local v1    # "errMsg":Ljava/lang/String;
    goto :goto_3

    .line 2561
    :cond_b
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(II)V

    .line 2564
    goto :goto_3

    .line 2496
    :cond_c
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2497
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->responsePutResult(Z)V

    goto :goto_3

    .line 2499
    :cond_d
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 2501
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->responseGetResult()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2504
    :goto_2
    goto :goto_3

    .line 2502
    :catch_0
    move-exception v0

    .line 2503
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_2

    .line 2506
    :cond_e
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getStatusCode()I

    move-result v1

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(II)V

    goto :goto_3

    .line 2577
    :cond_f
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v3, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(II)V

    .line 2578
    goto :goto_3

    .line 2574
    :cond_10
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2575
    nop

    .line 2591
    :goto_3
    return v4

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public responseGetFromCache()V
    .locals 16

    .line 2647
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x64

    const-string v6, "] "

    const-string v7, "GET RULE ID ["

    const/4 v8, 0x0

    const-string v10, "UtServiceModule"

    if-eq v1, v2, :cond_c

    const/16 v2, 0x66

    const/16 v11, 0x68

    if-eq v1, v2, :cond_0

    if-eq v1, v11, :cond_0

    goto/16 :goto_13

    .line 2765
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2766
    .local v1, "callBarringList":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    const/4 v2, 0x0

    .line 2767
    .local v2, "cbRule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v12}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v12

    invoke-static {v12}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v12

    .line 2768
    .local v12, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v13, 0x0

    .line 2770
    .local v13, "cbCache":Lcom/sec/internal/ims/ss/CallBarringData;
    iget-object v14, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v14, v14, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v14, v14, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v14, v11, :cond_1

    .line 2771
    iget-object v14, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v13, v14, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    goto :goto_0

    .line 2773
    :cond_1
    iget-object v14, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v13, v14, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 2776
    :goto_0
    iget-object v14, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v14}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v14

    iget-boolean v14, v14, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-eqz v14, :cond_5

    iget-object v14, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v14}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v14

    iget-boolean v14, v14, Lcom/sec/internal/ims/ss/UtFeatureData;->noMediaForCB:Z

    if-nez v14, :cond_5

    .line 2777
    invoke-static {}, Lcom/sec/internal/ims/ss/MEDIA;->values()[Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v14

    array-length v15, v14

    :goto_1
    if-ge v8, v15, :cond_4

    aget-object v3, v14, v8

    .line 2778
    .local v3, "m":Lcom/sec/internal/ims/ss/MEDIA;
    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v3, v4, :cond_2

    .line 2779
    goto :goto_2

    .line 2781
    :cond_2
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v13, v4, v3}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    .line 2782
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2784
    iget-object v4, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 2785
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;

    move-result-object v4

    .line 2786
    .local v4, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2777
    .end local v3    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v4    # "bundle":Landroid/os/Bundle;
    :cond_3
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 2790
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 2791
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v13, v3, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    .line 2792
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2794
    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 2795
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;

    move-result-object v3

    .line 2796
    .local v3, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2797
    .end local v3    # "bundle":Landroid/os/Bundle;
    goto/16 :goto_6

    .line 2800
    :cond_5
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v13, v3, v4}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    .line 2801
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2803
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/16 v4, 0xa

    if-ne v3, v4, :cond_6

    .line 2804
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v13}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->createRuleId(Lcom/sec/internal/ims/ss/CallBarringData;)Ljava/util/List;

    move-result-object v1

    goto :goto_3

    .line 2805
    :cond_6
    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 2806
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;

    move-result-object v3

    .line 2807
    .restart local v3    # "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2810
    .end local v3    # "bundle":Landroid/os/Bundle;
    :cond_7
    :goto_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 2811
    invoke-static {}, Lcom/sec/internal/ims/ss/MEDIA;->values()[Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    array-length v4, v3

    :goto_4
    if-ge v8, v4, :cond_a

    aget-object v5, v3, v8

    .line 2812
    .local v5, "m":Lcom/sec/internal/ims/ss/MEDIA;
    sget-object v9, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v5, v9, :cond_8

    .line 2813
    goto :goto_5

    .line 2816
    :cond_8
    iget-object v9, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v9, v9, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v9, v9, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v13, v9, v5}, Lcom/sec/internal/ims/ss/CallBarringData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v2

    .line 2817
    iget-object v9, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v9}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v9

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v10, v9, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2819
    iget-object v9, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_9

    .line 2820
    iget-object v9, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v9, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallBarringData$Rule;)Landroid/os/Bundle;

    move-result-object v9

    .line 2821
    .local v9, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2811
    .end local v5    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v9    # "bundle":Landroid/os/Bundle;
    :cond_9
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 2829
    :cond_a
    :goto_6
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v3, v11, :cond_b

    .line 2830
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    goto :goto_7

    .line 2832
    :cond_b
    const/4 v4, 0x1

    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 2834
    :goto_7
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v4, 0x5

    invoke-static {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V

    .line 2835
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 2836
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Landroid/os/Bundle;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    goto/16 :goto_13

    .line 2649
    .end local v1    # "callBarringList":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .end local v2    # "cbRule":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .end local v12    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v13    # "cbCache":Lcom/sec/internal/ims/ss/CallBarringData;
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2651
    .local v1, "callForwardList":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v8}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2652
    const/4 v2, 0x0

    .line 2653
    .local v2, "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_15

    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v5, 0x5

    if-ne v3, v5, :cond_d

    goto/16 :goto_c

    .line 2710
    :cond_d
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v3

    iget-boolean v3, v3, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    if-eqz v3, :cond_10

    .line 2711
    invoke-static {}, Lcom/sec/internal/ims/ss/MEDIA;->values()[Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v3

    array-length v4, v3

    move-object v5, v2

    move v2, v8

    .end local v2    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .local v5, "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :goto_8
    if-ge v2, v4, :cond_14

    aget-object v9, v3, v2

    .line 2712
    .local v9, "m":Lcom/sec/internal/ims/ss/MEDIA;
    sget-object v11, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v9, v11, :cond_e

    .line 2713
    goto :goto_9

    .line 2715
    :cond_e
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v12, v12, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v11, v12, v9}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v5

    .line 2716
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v11}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2718
    iget-object v11, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_f

    .line 2719
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v11, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v11

    .line 2720
    .local v11, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2711
    .end local v9    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v11    # "bundle":Landroid/os/Bundle;
    :cond_f
    :goto_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 2724
    .end local v5    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .restart local v2    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_10
    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v5, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v5

    .line 2725
    .end local v2    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .restart local v5    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2727
    iget-object v2, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_11

    .line 2728
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v2

    .line 2729
    .local v2, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2732
    .end local v2    # "bundle":Landroid/os/Bundle;
    :cond_11
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 2733
    invoke-static {}, Lcom/sec/internal/ims/ss/MEDIA;->values()[Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v2

    array-length v3, v2

    move v4, v8

    :goto_a
    if-ge v4, v3, :cond_14

    aget-object v9, v2, v4

    .line 2734
    .restart local v9    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    sget-object v11, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    if-ne v9, v11, :cond_12

    .line 2735
    goto :goto_b

    .line 2737
    :cond_12
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v11, v11, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v12, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v12, v12, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v12, v12, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    invoke-virtual {v11, v12, v9}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v5

    .line 2738
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v11}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2740
    iget-object v11, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_13

    .line 2741
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v11, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v11

    .line 2742
    .restart local v11    # "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2733
    .end local v9    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v11    # "bundle":Landroid/os/Bundle;
    :cond_13
    :goto_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 2748
    :cond_14
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 2749
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v3, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v5

    .line 2750
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2752
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v2

    .line 2753
    .restart local v2    # "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_12

    .line 2654
    .end local v5    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .local v2, "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_15
    :goto_c
    const/4 v3, 0x0

    .line 2655
    .local v3, "startCond":I
    iget-object v5, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v5, v5, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v5, v5, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const/4 v6, 0x5

    if-ne v5, v6, :cond_16

    .line 2656
    const/4 v3, 0x1

    .line 2659
    :cond_16
    invoke-static {}, Lcom/sec/internal/ims/ss/MEDIA;->values()[Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v5

    array-length v6, v5

    move-object v7, v2

    move v2, v8

    .end local v2    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .local v7, "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :goto_d
    if-ge v2, v6, :cond_1f

    aget-object v9, v5, v2

    .line 2660
    .restart local v9    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    iget-object v11, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v11}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "MEDIA = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2661
    const/4 v11, 0x0

    .line 2662
    .local v11, "tmpTarget":Ljava/lang/String;
    const/4 v12, -0x1

    .line 2663
    .local v12, "tmpState":I
    const/4 v13, 0x1

    .line 2665
    .local v13, "valid":Z
    move v14, v3

    .local v14, "cond":I
    :goto_e
    if-ge v14, v4, :cond_1d

    .line 2666
    iget-object v15, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v15, v15, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-virtual {v15, v14, v9}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v7

    .line 2667
    iget-object v15, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v15}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v15

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "GET RULE ID "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v15, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2669
    iget-object v4, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    if-nez v4, :cond_17

    .line 2670
    const/4 v13, 0x0

    .line 2671
    goto :goto_11

    .line 2674
    :cond_17
    const/4 v4, -0x1

    if-ne v12, v4, :cond_18

    .line 2675
    iget-object v4, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/Condition;->state:Z

    move v12, v4

    .end local v12    # "tmpState":I
    .local v4, "tmpState":I
    goto :goto_f

    .line 2676
    .end local v4    # "tmpState":I
    .restart local v12    # "tmpState":I
    :cond_18
    iget-object v4, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v4, v4, Lcom/sec/internal/ims/ss/Condition;->state:Z

    if-eq v12, v4, :cond_19

    .line 2677
    const/4 v13, 0x0

    .line 2678
    goto :goto_11

    .line 2681
    :cond_19
    :goto_f
    if-nez v12, :cond_1a

    .line 2682
    goto :goto_10

    .line 2685
    :cond_1a
    if-nez v11, :cond_1b

    .line 2686
    iget-object v4, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    move-object v11, v4

    .end local v11    # "tmpTarget":Ljava/lang/String;
    .local v4, "tmpTarget":Ljava/lang/String;
    goto :goto_10

    .line 2687
    .end local v4    # "tmpTarget":Ljava/lang/String;
    .restart local v11    # "tmpTarget":Ljava/lang/String;
    :cond_1b
    iget-object v4, v7, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c

    .line 2688
    const/4 v13, 0x0

    .line 2689
    goto :goto_11

    .line 2665
    :cond_1c
    :goto_10
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x4

    const/4 v8, 0x0

    goto :goto_e

    .line 2693
    .end local v14    # "cond":I
    :cond_1d
    :goto_11
    if-eqz v13, :cond_1e

    .line 2694
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v4

    const-string v8, "This target number is valid for CF ALL."

    invoke-static {v10, v4, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2695
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4, v7}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)Landroid/os/Bundle;

    move-result-object v4

    .line 2696
    .local v4, "bundle":Landroid/os/Bundle;
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2659
    .end local v4    # "bundle":Landroid/os/Bundle;
    .end local v9    # "m":Lcom/sec/internal/ims/ss/MEDIA;
    .end local v11    # "tmpTarget":Ljava/lang/String;
    .end local v12    # "tmpState":I
    .end local v13    # "valid":Z
    :cond_1e
    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x4

    const/4 v8, 0x0

    goto/16 :goto_d

    .line 2700
    :cond_1f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 2701
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v2

    const-string v4, "There is no matched rule for CF ALL."

    invoke-static {v10, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2702
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 2703
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v4, "status"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2704
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    const-string/jumbo v5, "serviceClass"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2705
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const-string v5, "condition"

    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2706
    iget-object v4, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Landroid/os/Bundle;)V

    .line 2707
    goto :goto_13

    .line 2709
    .end local v2    # "bundle":Landroid/os/Bundle;
    .end local v3    # "startCond":I
    :cond_20
    move-object v5, v7

    .line 2757
    .end local v7    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .restart local v5    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_21
    :goto_12
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 2758
    const/4 v3, 0x5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V

    .line 2759
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v2, v3, v6, v7}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IJ)V

    .line 2760
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v3, 0x0

    new-array v3, v3, [Landroid/os/Bundle;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 2762
    nop

    .line 2840
    .end local v1    # "callForwardList":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .end local v5    # "cfRule":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :goto_13
    return-void
.end method

.method public responseGetResult()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2843
    new-instance v0, Lcom/sec/internal/ims/ss/UtXmlParse;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/UtXmlParse;-><init>()V

    .line 2845
    .local v0, "parse":Lcom/sec/internal/ims/ss/UtXmlParse;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Print Result"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UtServiceModule"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2847
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x64

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_d

    const/16 v2, 0x66

    const/16 v5, 0x69

    const/16 v6, 0x67

    const/16 v7, 0x68

    if-eq v1, v2, :cond_a

    if-eq v1, v7, :cond_a

    const/16 v2, 0x6a

    if-eq v1, v2, :cond_8

    const/16 v2, 0x6c

    if-eq v1, v2, :cond_7

    const/16 v2, 0x6e

    if-eq v1, v2, :cond_6

    const/16 v2, 0x70

    if-eq v1, v2, :cond_6

    const/16 v2, 0x72

    if-eq v1, v2, :cond_4

    const/16 v2, 0x74

    if-eq v1, v2, :cond_0

    goto/16 :goto_3

    .line 2924
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    .line 2925
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-ne v1, v3, :cond_2

    .line 2926
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2927
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    if-ne v1, v7, :cond_1

    .line 2928
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v5, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2929
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    goto :goto_0

    .line 2931
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2932
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 2934
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2935
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    goto :goto_1

    .line 2937
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2100(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v5

    iput v5, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2938
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2939
    new-array v1, v3, [Landroid/os/Bundle;

    .line 2940
    .local v1, "callBarringList":[Landroid/os/Bundle;
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 2941
    .local v2, "bundle":Landroid/os/Bundle;
    const-string/jumbo v3, "status"

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2942
    const/16 v3, 0xff

    const-string/jumbo v5, "serviceClass"

    invoke-virtual {v2, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2943
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v3, v3, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    const-string v5, "condition"

    invoke-virtual {v2, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2944
    aput-object v2, v1, v4

    .line 2945
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest([Landroid/os/Bundle;)V

    .line 2947
    .end local v1    # "callBarringList":[Landroid/os/Bundle;
    .end local v2    # "bundle":Landroid/os/Bundle;
    :goto_1
    return-void

    .line 2949
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)I

    .line 2950
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    goto/16 :goto_3

    .line 2849
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-ne v1, v3, :cond_5

    .line 2850
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x73

    iput v2, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2851
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2852
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2853
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2854
    return-void

    .line 2857
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseCallWaitingOrClip(Ljava/lang/String;)Z

    move-result v1

    .line 2858
    .local v1, "result":Z
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Z)V

    .line 2859
    goto/16 :goto_3

    .line 2922
    .end local v1    # "result":Z
    :cond_6
    goto/16 :goto_3

    .line 2913
    :cond_7
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 2914
    .local v1, "clir":[I
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseClir(Ljava/lang/String;)I

    move-result v2

    aput v2, v1, v4

    .line 2915
    const/4 v2, 0x4

    aput v2, v1, v3

    .line 2916
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 2917
    .local v2, "clirData":Landroid/os/Bundle;
    const-string/jumbo v3, "queryClir"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    .line 2918
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Landroid/os/Bundle;)V

    .line 2919
    goto/16 :goto_3

    .line 2905
    .end local v1    # "clir":[I
    .end local v2    # "clirData":Landroid/os/Bundle;
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseCallWaitingOrClip(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 2906
    goto :goto_2

    :cond_9
    move v3, v4

    :goto_2
    move v1, v3

    .line 2907
    .local v1, "status":I
    new-instance v2, Landroid/telephony/ims/ImsSsInfo;

    const-string v3, ""

    invoke-direct {v2, v1, v3}, Landroid/telephony/ims/ImsSsInfo;-><init>(ILjava/lang/String;)V

    .line 2908
    .local v2, "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 2909
    .local v3, "clipData":Landroid/os/Bundle;
    const-string v4, "imsSsInfo"

    invoke-virtual {v3, v4, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 2910
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest(Landroid/os/Bundle;)V

    .line 2911
    goto/16 :goto_3

    .line 2878
    .end local v1    # "status":I
    .end local v2    # "ssInfo":Landroid/telephony/ims/ImsSsInfo;
    .end local v3    # "clipData":Landroid/os/Bundle;
    :cond_a
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseCallBarring(Ljava/lang/String;)Lcom/sec/internal/ims/ss/CallBarringData;

    move-result-object v1

    .line 2880
    .local v1, "cbData":Lcom/sec/internal/ims/ss/CallBarringData;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v2, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    if-ne v2, v7, :cond_b

    .line 2881
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mOCBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 2882
    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v2

    if-ne v2, v3, :cond_c

    .line 2883
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v5, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2884
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2885
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasOCBCache:Z

    .line 2886
    iget-object v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2887
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2888
    return-void

    .line 2891
    :cond_b
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mICBCache:Lcom/sec/internal/ims/ss/CallBarringData;

    .line 2892
    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v2

    if-ne v2, v3, :cond_c

    .line 2893
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iput v6, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2894
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2895
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasICBCache:Z

    .line 2896
    iget-object v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2897
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2898
    return-void

    .line 2901
    :cond_c
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->responseGetFromCache()V

    .line 2903
    goto :goto_3

    .line 2861
    .end local v1    # "cbData":Lcom/sec/internal/ims/ss/CallBarringData;
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->mResponseData:Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtXmlParse;->parseCallForwarding(Ljava/lang/String;)Lcom/sec/internal/ims/ss/CallForwardingData;

    move-result-object v1

    .line 2862
    .local v1, "cfData":Lcom/sec/internal/ims/ss/CallForwardingData;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-object v1, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    .line 2864
    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v2

    if-ne v2, v3, :cond_e

    .line 2865
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v5, 0x65

    iput v5, v2, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    .line 2866
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$3202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2867
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iput-boolean v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mHasCFCache:Z

    .line 2868
    iget-object v4, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2869
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2870
    return-void

    .line 2873
    :cond_e
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->responseGetFromCache()V

    .line 2875
    nop

    .line 2953
    .end local v1    # "cfData":Lcom/sec/internal/ims/ss/CallForwardingData;
    :goto_3
    return-void
.end method

.method public responsePutResult(Z)V
    .locals 7
    .param p1, "success"    # Z

    .line 2595
    const-string v0, "UtServiceModule"

    if-nez p1, :cond_0

    .line 2596
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v2, "PUT Failed"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2597
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    goto/16 :goto_1

    .line 2599
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->type:I

    const/16 v2, 0x65

    const/4 v3, 0x3

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->action:I

    if-ne v1, v3, :cond_1

    .line 2600
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mPreviousCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mCFCache:Lcom/sec/internal/ims/ss/CallForwardingData;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v4, v4, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v6, v5, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v6, v6, Lcom/sec/internal/ims/ss/UtProfile;->serviceClass:I

    invoke-static {v5, v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)Lcom/sec/internal/ims/ss/MEDIA;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/ss/CallForwardingData;->getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/CallForwardingData;->copyRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V

    .line 2604
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    const/4 v2, 0x7

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 2605
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2606
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2607
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2602(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2608
    return-void

    .line 2609
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    const/4 v5, 0x6

    if-eqz v1, :cond_3

    .line 2610
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5600(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2611
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2612
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2613
    return-void

    .line 2614
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 2615
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-eq v1, v3, :cond_6

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v1, v1, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v1, v5, :cond_4

    goto :goto_0

    .line 2619
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v3, "Separated CF ALL - PUTs are on going."

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2620
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0xf

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5700(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;I)V

    .line 2621
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mThisSm:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v3, 0x198

    const-wide/16 v4, 0x7ef4

    invoke-virtual {v0, v1, v3, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessageDelayed(IIJ)V

    .line 2622
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    iget v0, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    if-ne v0, v2, :cond_5

    .line 2623
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mProfile:Lcom/sec/internal/ims/ss/UtProfile;

    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/ss/UtProfile;->condition:I

    .line 2625
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2626
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2627
    return-void

    .line 2616
    :cond_6
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v2, "Separated CF ALL - PUTs are completed."

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2617
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2802(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2632
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2400(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2633
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->mRequestState:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$RequestState;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5900(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 2634
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(I)V

    .line 2635
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2402(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 2636
    return-void

    .line 2639
    :cond_8
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedFirstGet:Z

    if-eqz v0, :cond_9

    .line 2640
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$6000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    .line 2642
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$ResponseState;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->completeUtRequest()V

    .line 2644
    :goto_1
    return-void
.end method
