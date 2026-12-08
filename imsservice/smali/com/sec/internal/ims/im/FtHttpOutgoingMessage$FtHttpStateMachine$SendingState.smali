.class final Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;
.super Lcom/sec/internal/ims/util/State;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "SendingState"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    .line 223
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 3

    .line 227
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SendingState enter msgId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->updateState()V

    .line 230
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->acquireWakeLock()V

    .line 231
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 235
    const/4 v0, 0x1

    .line 237
    .local v0, "retVal":Z
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x8

    if-eq v1, v2, :cond_7

    const/16 v2, 0xc

    if-eq v1, v2, :cond_4

    const/16 v3, 0x14

    if-eq v1, v3, :cond_0

    .line 286
    const/4 v0, 0x0

    goto/16 :goto_1

    .line 256
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;

    .line 257
    .local v1, "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->validateFileResizeResponse(Lcom/sec/internal/ims/im/event/FileResizeResponse;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 258
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 259
    .local v3, "file":Ljava/io/File;
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileSize:J

    .line 260
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFileName:Ljava/lang/String;

    .line 261
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/FileResizeResponse;->resizedFilePath:Ljava/lang/String;

    iput-object v5, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mFilePath:Ljava/lang/String;

    .line 262
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v5, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 263
    iget-object v4, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v4, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v5, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->sendSlmFile(Landroid/os/Message;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 264
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1800(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 266
    .end local v3    # "file":Ljava/io/File;
    :cond_1
    goto/16 :goto_1

    .line 267
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v2, :cond_3

    .line 268
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 270
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1900(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 272
    goto/16 :goto_1

    .line 239
    .end local v1    # "resizeResponse":Lcom/sec/internal/ims/im/event/FileResizeResponse;
    :cond_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 240
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_9

    .line 241
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/event/FtResult;

    .line 242
    .local v2, "result":Lcom/sec/internal/ims/im/event/FtResult;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SLM send file done : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Ljava/lang/String;)V

    .line 243
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/FtResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v3, v4, :cond_5

    .line 244
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v4, v2, Lcom/sec/internal/ims/im/event/FtResult;->mRawHandle:Ljava/lang/Object;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mRawHandle:Ljava/lang/Object;

    .line 245
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$InProgressState;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1600(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_0

    .line 247
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getFtFallbackAllFail()Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-boolean v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mIsGroupChat:Z

    if-nez v3, :cond_6

    .line 248
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    iput-object v4, v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 250
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$1700(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 252
    .end local v2    # "result":Lcom/sec/internal/ims/im/event/FtResult;
    :goto_0
    goto :goto_1

    .line 275
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/CancelReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    .line 276
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mRawHandle:Ljava/lang/Object;

    if-nez v1, :cond_8

    .line 277
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mRawHandle is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$500(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CanceledState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$2000(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    goto :goto_1

    .line 280
    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->this$0:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    iget-object v2, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->mCancelReason:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->sendCancelFtSession(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 281
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$SendingState;->this$1:Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$2100(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine$CancelingState;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;->access$2200(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$FtHttpStateMachine;Lcom/sec/internal/ims/util/IState;)V

    .line 283
    nop

    .line 289
    :cond_9
    :goto_1
    return v0
.end method
