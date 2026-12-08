.class Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;
.super Lcom/sec/sve/IImsMediaEventListener$Stub;
.source "ResipMediaHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    .line 105
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-direct {p0}, Lcom/sec/sve/IImsMediaEventListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioRtpRtcpTimeout(II)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "event"    # I

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAudioRtpRtcpTimeout "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 110
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setChannelId(I)V

    .line 111
    div-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 112
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setAudioEvent(I)V

    .line 114
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 115
    return-void
.end method

.method public onDtmfEvent(II)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "dtmfKey"    # I

    .line 351
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDtmfEvent dtmfKey : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 353
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setDtmfEvent(I)V

    .line 354
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setDtmfKey(I)V

    .line 355
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 356
    return-void
.end method

.method public onRecordEvent(II)V
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "errCode"    # I

    .line 360
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRecordEvent errCode : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 362
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 363
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 364
    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    .line 365
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    goto :goto_0

    .line 366
    :cond_0
    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    .line 367
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 369
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$2300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 370
    return-void
.end method

.method public onRelayChannelEvent(II)V
    .locals 3
    .param p1, "channelId"    # I
    .param p2, "event"    # I

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRelayChannelEvent channelId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " event : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 343
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayChannelEvent(I)V

    .line 344
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayChannelId(I)V

    .line 346
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 347
    return-void
.end method

.method public onRelayEvent(II)V
    .locals 3
    .param p1, "streamId"    # I
    .param p2, "event"    # I

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRelayEvent streamId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " event : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    if-gtz p2, :cond_0

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Invalid Relay Event"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return-void

    .line 305
    :cond_0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1

    goto :goto_0

    .line 310
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->sendRelayEvent(II)V

    .line 313
    :goto_0
    return-void
.end method

.method public onRelayRtpStats(IIIIIII)V
    .locals 11
    .param p1, "streamId"    # I
    .param p2, "sessionId"    # I
    .param p3, "lossData"    # I
    .param p4, "delay"    # I
    .param p5, "jitter"    # I
    .param p6, "measuredPeriod"    # I
    .param p7, "direction"    # I

    .line 329
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 330
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayStreamEvent(I)V

    .line 331
    move v1, p1

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setStreamId(I)V

    .line 332
    move v9, p2

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 334
    new-instance v10, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    move-object v2, v10

    move v3, p1

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;-><init>(IIIIII)V

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayRtpStats(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V

    .line 336
    move-object v2, p0

    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 337
    return-void
.end method

.method public onRelayStreamEvent(III)V
    .locals 3
    .param p1, "streamId"    # I
    .param p2, "event"    # I
    .param p3, "sessionId"    # I

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRelayStreamEvent streamId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " event : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Session Id : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 320
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRelayStreamEvent(I)V

    .line 321
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setStreamId(I)V

    .line 322
    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 324
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 325
    return-void
.end method

.method public onRtpLossRate(IIFF)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "interval"    # I
    .param p3, "lossRate"    # F
    .param p4, "jitter"    # F

    .line 119
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 120
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setChannelId(I)V

    .line 121
    div-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 122
    const/16 v1, 0x4e

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setAudioEvent(I)V

    .line 124
    new-instance v1, Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p3, p4, v2}, Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;-><init>(IFFI)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRtpLossRate(Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;)V

    .line 126
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 127
    return-void
.end method

.method public onRtpStats(IIIIII)V
    .locals 9
    .param p1, "channel"    # I
    .param p2, "lossData"    # I
    .param p3, "delay"    # I
    .param p4, "jitter"    # I
    .param p5, "measuredPeriod"    # I
    .param p6, "direction"    # I

    .line 131
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 132
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setChannelId(I)V

    .line 133
    div-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 134
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setAudioEvent(I)V

    .line 136
    new-instance v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;

    move-object v2, v1

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;-><init>(IIIIII)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setAudioRtpStats(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$AudioRtpStats;)V

    .line 138
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$300(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 139
    return-void
.end method

.method public onTextReceive(IILjava/lang/String;II)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "sessionId"    # I
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "length"    # I
    .param p5, "event"    # I

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$800(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTextReceive "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 275
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setTextEvent(I)V

    .line 276
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setChannelId(I)V

    .line 277
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 278
    div-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 279
    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRttText(Ljava/lang/String;)V

    .line 280
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setRttTextLen(I)V

    .line 282
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$900(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 283
    return-void
.end method

.method public onTextRtpRtcpTimeout(II)V
    .locals 3
    .param p1, "channel"    # I
    .param p2, "event"    # I

    .line 287
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1000(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTextRtpRtcpTimeout "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 289
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setTextEvent(I)V

    .line 290
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setChannelId(I)V

    .line 291
    div-int/lit8 v1, p1, 0x8

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setPhoneId(I)V

    .line 293
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$1100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 294
    return-void
.end method

.method public onVideoEvent(IIIII)V
    .locals 3
    .param p1, "result"    # I
    .param p2, "event"    # I
    .param p3, "sessionId"    # I
    .param p4, "arg1"    # I
    .param p5, "arg2"    # I

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$400(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Result : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " event : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " session id : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$500(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Invalid Video Event"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :cond_0
    const/16 v0, 0x3ef

    if-lt p3, v0, :cond_1

    .line 152
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$600(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ignore PTT Video Event in legacy VoLTE"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    return-void

    .line 156
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;-><init>()V

    .line 157
    .local v0, "me":Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setSessionID(I)V

    .line 159
    const/16 v1, 0x75

    if-eq p2, v1, :cond_2

    packed-switch p2, :pswitch_data_0

    packed-switch p2, :pswitch_data_1

    packed-switch p2, :pswitch_data_2

    packed-switch p2, :pswitch_data_3

    packed-switch p2, :pswitch_data_4

    packed-switch p2, :pswitch_data_5

    goto/16 :goto_0

    .line 265
    :pswitch_0
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    goto/16 :goto_0

    .line 262
    :pswitch_1
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 263
    goto/16 :goto_0

    .line 259
    :pswitch_2
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 260
    goto/16 :goto_0

    .line 256
    :pswitch_3
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 257
    goto/16 :goto_0

    .line 252
    :pswitch_4
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 253
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 254
    goto/16 :goto_0

    .line 248
    :pswitch_5
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 249
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 250
    goto/16 :goto_0

    .line 244
    :pswitch_6
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 245
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 246
    goto/16 :goto_0

    .line 240
    :pswitch_7
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 241
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 242
    goto/16 :goto_0

    .line 236
    :pswitch_8
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 237
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 238
    goto/16 :goto_0

    .line 232
    :pswitch_9
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 233
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 234
    goto/16 :goto_0

    .line 193
    :pswitch_a
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 194
    goto/16 :goto_0

    .line 190
    :pswitch_b
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 191
    goto/16 :goto_0

    .line 187
    :pswitch_c
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 188
    goto/16 :goto_0

    .line 184
    :pswitch_d
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 185
    goto/16 :goto_0

    .line 181
    :pswitch_e
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 182
    goto/16 :goto_0

    .line 171
    :pswitch_f
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTCP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 172
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 173
    goto :goto_0

    .line 167
    :pswitch_10
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 168
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 169
    goto :goto_0

    .line 228
    :pswitch_11
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 229
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 230
    goto :goto_0

    .line 223
    :pswitch_12
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setWidth(I)V

    .line 224
    invoke-virtual {v0, p5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setHeight(I)V

    .line 225
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CHANGE_PEER_DIMENSION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 226
    goto :goto_0

    .line 215
    :pswitch_13
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NO_FAR_FRAME:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 216
    goto :goto_0

    .line 178
    :pswitch_14
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 179
    goto :goto_0

    .line 175
    :pswitch_15
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 176
    goto :goto_0

    .line 202
    :pswitch_16
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 203
    goto :goto_0

    .line 161
    :pswitch_17
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_FIRST_FRAME_READY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 162
    goto :goto_0

    .line 196
    :pswitch_18
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 197
    goto :goto_0

    .line 199
    :pswitch_19
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 200
    goto :goto_0

    .line 164
    :pswitch_1a
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_AVAILABLE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 165
    goto :goto_0

    .line 212
    :pswitch_1b
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 213
    goto :goto_0

    .line 207
    :pswitch_1c
    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_SUCCEEDED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setState(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;)V

    .line 208
    goto :goto_0

    .line 220
    :cond_2
    :pswitch_1d
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;->setVideoEvent(I)V

    .line 221
    nop

    .line 268
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler$1;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;->access$700(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;)Lcom/sec/internal/ims/util/RegistrantList;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 269
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_1c
        :pswitch_1b
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x14
        :pswitch_10
        :pswitch_f
        :pswitch_1d
        :pswitch_1d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1e
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x32
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x3c
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x46
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
