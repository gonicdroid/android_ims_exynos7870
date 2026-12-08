.class Lcom/sec/internal/ims/csh/VideoShare$InitialState;
.super Lcom/sec/internal/ims/util/State;
.source "VideoShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/VideoShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InitialState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShare;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/csh/VideoShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/VideoShare;
    .param p2, "x1"    # Lcom/sec/internal/ims/csh/VideoShare$1;

    .line 294
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VideoShare$InitialState;-><init>(Lcom/sec/internal/ims/csh/VideoShare;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 297
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InitialState: enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v0}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 299
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 303
    const/4 v0, 0x1

    .line 304
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v1, v2, :cond_4

    if-eq v1, v3, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    .line 339
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 332
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$900(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/VideoShareModule;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    iget-object v4, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    .line 333
    invoke-static {v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    iget-object v5, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    .line 334
    invoke-static {v5}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v5

    iget-object v5, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 332
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/csh/VideoShareModule;->notityIncommingSession(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    .line 335
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v1}, Lcom/sec/internal/ims/csh/VideoShare;->access$1000(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/csh/VideoShare;->access$1100(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 336
    goto :goto_1

    .line 319
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShare;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Session started."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 321
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;

    .line 322
    .local v2, "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    iget v4, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mSessionNumber:I

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$402(Lcom/sec/internal/ims/csh/VideoShare;I)I

    .line 323
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$400(Lcom/sec/internal/ims/csh/VideoShare;)I

    move-result v3

    if-ltz v3, :cond_3

    iget-object v3, v2, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    sget-object v4, Lcom/sec/internal/ims/csh/CshErrorReason;->SUCCESS:Lcom/sec/internal/ims/csh/CshErrorReason;

    if-eq v3, v4, :cond_2

    goto :goto_0

    .line 327
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$700(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$800(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    .line 329
    goto :goto_1

    .line 324
    :cond_3
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    sget-object v4, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->FAILED_INITIATION:Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;

    invoke-virtual {v4}, Lcom/gsma/services/rcs/sharing/video/VideoSharing$ReasonCode;->toInt()I

    move-result v4

    iput v4, v3, Lcom/sec/internal/ims/csh/CshInfo;->reasonCode:I

    .line 325
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$500(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/util/State;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/csh/VideoShare;->access$600(Lcom/sec/internal/ims/csh/VideoShare;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 306
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "sessionResult":Lcom/sec/internal/ims/csh/event/CshSessionResult;
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/csh/VideoShare;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 312
    .local v1, "cb":Landroid/os/Message;
    new-instance v2, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;

    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    .line 313
    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$200(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/sec/internal/ims/csh/event/VshStartSessionParams;-><init>(Ljava/lang/String;Landroid/os/Message;)V

    .line 314
    .local v2, "params":Lcom/sec/internal/ims/csh/event/VshStartSessionParams;
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VideoShare$InitialState;->this$0:Lcom/sec/internal/ims/csh/VideoShare;

    invoke-static {v3}, Lcom/sec/internal/ims/csh/VideoShare;->access$300(Lcom/sec/internal/ims/csh/VideoShare;)Lcom/sec/internal/ims/csh/IvshServiceInterface;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/csh/IvshServiceInterface;->startVshSession(Lcom/sec/internal/ims/csh/event/VshStartSessionParams;)V

    .line 316
    nop

    .line 342
    .end local v1    # "cb":Landroid/os/Message;
    .end local v2    # "params":Lcom/sec/internal/ims/csh/event/VshStartSessionParams;
    :goto_1
    return v0
.end method
