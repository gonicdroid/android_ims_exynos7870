.class Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;
.super Landroid/os/Handler;
.source "ImsMediaController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/util/ImsMediaController;-><init>(Landroid/os/Looper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;
    .param p2, "x0"    # Landroid/os/Looper;

    .line 133
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .line 136
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 137
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 139
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_5

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    goto/16 :goto_2

    .line 145
    :cond_0
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 146
    .local v1, "extStreamId":I
    iget v3, p1, Landroid/os/Message;->arg2:I

    .line 147
    .local v3, "intStreamId":I
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVT_RETRY_CREATE_RELAY_CHANNEL extStreamId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " intStreamId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object v4, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$200(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Ljava/util/HashMap;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 149
    .local v4, "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v5}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$200(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Ljava/util/HashMap;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;

    .line 150
    .local v5, "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    if-eqz v4, :cond_4

    if-eqz v5, :cond_4

    .line 151
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-virtual {v4}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$300(Lcom/sec/internal/ims/volte2/util/ImsMediaController;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v6

    .line 152
    .local v6, "extSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-virtual {v5}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->getSessionId()I

    move-result v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$300(Lcom/sec/internal/ims/volte2/util/ImsMediaController;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v7

    .line 153
    .local v7, "intSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$400(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Z

    move-result v8

    if-eqz v8, :cond_4

    if-eqz v6, :cond_4

    if-eqz v7, :cond_4

    .line 155
    iget-object v8, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$500(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    move-result-object v8

    invoke-interface {v8, v1, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreCreateRelayChannel(II)I

    move-result v8

    .line 156
    .local v8, "relayChannel":I
    const/4 v9, -0x1

    if-le v8, v9, :cond_3

    .line 157
    invoke-virtual {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v9, v10, :cond_2

    invoke-virtual {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->HeldCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-ne v9, v10, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 158
    .local v2, "relayDirection":I
    :cond_2
    :goto_0
    const v9, 0x70000004

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ","

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 159
    iget-object v9, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v9}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$500(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;

    move-result-object v9

    invoke-interface {v9, v8, v2}, Lcom/sec/internal/ims/imsservice/handler/intf/IMediaServiceInterface;->sreStartRelayChannel(II)I

    .line 160
    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 161
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;->setRelayChannelId(I)V

    .line 162
    .end local v2    # "relayDirection":I
    goto :goto_1

    .line 163
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "failed to create relay channel mRelayChannel: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    .end local v6    # "extSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v7    # "intSession":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v8    # "relayChannel":I
    :cond_4
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$600(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)V

    .line 168
    goto :goto_2

    .line 141
    .end local v1    # "extStreamId":I
    .end local v3    # "intStreamId":I
    .end local v4    # "extRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    .end local v5    # "intRS":Lcom/sec/internal/ims/volte2/util/ImsMediaController$RelayStreams;
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$1;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$000(Lcom/sec/internal/ims/volte2/util/ImsMediaController;Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;)V

    .line 142
    nop

    .line 173
    :goto_2
    return-void
.end method
