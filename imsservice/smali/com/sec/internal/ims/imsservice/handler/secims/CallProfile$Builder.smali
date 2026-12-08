.class public Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
.super Ljava/lang/Object;
.source "CallProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field amrBeMaxRed:I

.field amrBeWbMaxRed:I

.field amrMode:Ljava/lang/String;

.field amrOaMaxRed:I

.field amrOaPayloadType:I

.field amrOaWbMaxRed:I

.field amrOpenPayloadType:I

.field amrPayloadType:I

.field amrWbMode:Ljava/lang/String;

.field amrWbOaPayloadType:I

.field amrWbPayloadType:I

.field audioAs:I

.field audioAvpf:Z

.field audioCodec:Ljava/lang/String;

.field audioPort:I

.field audioRr:I

.field audioRs:I

.field audioRtcpXr:Z

.field audioSrtp:Z

.field displayFormat:Ljava/lang/String;

.field displayFormatHevc:Ljava/lang/String;

.field dtmfMode:I

.field dtmfPayloadType:I

.field dtmfWbPayloadType:I

.field enableAvSync:Z

.field enableEvsCodec:Z

.field enableRtcpOnActiveCall:Z

.field enableScr:Z

.field evs2ndPayload:I

.field evsBandwidthReceive:Ljava/lang/String;

.field evsBandwidthReceiveExt:Ljava/lang/String;

.field evsBandwidthSend:Ljava/lang/String;

.field evsBandwidthSendExt:Ljava/lang/String;

.field evsBitRateReceive:Ljava/lang/String;

.field evsBitRateReceiveExt:Ljava/lang/String;

.field evsBitRateSend:Ljava/lang/String;

.field evsBitRateSendExt:Ljava/lang/String;

.field evsChannelAwareReceive:Ljava/lang/String;

.field evsChannelRecv:Ljava/lang/String;

.field evsChannelSend:Ljava/lang/String;

.field evsCodecModeRequest:Ljava/lang/String;

.field evsDefaultBandwidth:Ljava/lang/String;

.field evsDefaultBitrate:Ljava/lang/String;

.field evsDiscontinuousTransmission:Ljava/lang/String;

.field evsDtxRecv:Ljava/lang/String;

.field evsHeaderFull:Ljava/lang/String;

.field evsLimitedCodec:Ljava/lang/String;

.field evsMaxRed:I

.field evsModeSwitch:Ljava/lang/String;

.field evsPayload:I

.field evsPayloadExt:I

.field frameRate:I

.field h263QcifPayloadType:I

.field h264720pLPayloadType:I

.field h264720pPayloadType:I

.field h264CifLPayloadType:I

.field h264CifPayloadType:I

.field h264QvgaLPayloadType:I

.field h264QvgaPayloadType:I

.field h264VgaLPayloadType:I

.field h264VgaPayloadType:I

.field h265Hd720PayloadType:I

.field ignoreRtcpTimeoutOnHoldCall:Z

.field maxPTime:I

.field pTime:I

.field packetizationMode:Ljava/lang/String;

.field rtcpTimeout:I

.field rtpTimeout:I

.field textAs:I

.field textAvpf:Z

.field textRr:I

.field textRs:I

.field textSrtp:Z

.field videoAs:I

.field videoAvpf:Z

.field videoCapabilities:Z

.field videoCodec:Ljava/lang/String;

.field videoPort:I

.field videoRr:I

.field videoRs:I

.field videoRtcpXr:Z

.field videoSrtp:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    const/16 v0, 0x14

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->pTime:I

    .line 220
    const/16 v0, 0xf0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->maxPTime:I

    return-void
.end method

.method public static newBuilder()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 1

    .line 285
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public build()Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;
    .locals 1

    .line 289
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;)V

    return-object v0
.end method

.method public setAmrBeMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrBeMaxRed"    # I

    .line 343
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrBeMaxRed:I

    .line 344
    return-object p0
.end method

.method public setAmrBeWbMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrBeWbMaxRed"    # I

    .line 353
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrBeWbMaxRed:I

    .line 354
    return-object p0
.end method

.method public setAmrMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrMode"    # Ljava/lang/String;

    .line 363
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrMode:Ljava/lang/String;

    .line 364
    return-object p0
.end method

.method public setAmrOaMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrOaMaxRed"    # I

    .line 338
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrOaMaxRed:I

    .line 339
    return-object p0
.end method

.method public setAmrOaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrOaPayloadType"    # I

    .line 308
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrOaPayloadType:I

    .line 309
    return-object p0
.end method

.method public setAmrOaWbMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrOaWbMaxRed"    # I

    .line 348
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrOaWbMaxRed:I

    .line 349
    return-object p0
.end method

.method public setAmrOpenPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrOpenPayloadType"    # I

    .line 323
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrOpenPayloadType:I

    .line 324
    return-object p0
.end method

.method public setAmrPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrPayloadType"    # I

    .line 303
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrPayloadType:I

    .line 304
    return-object p0
.end method

.method public setAmrWbMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrWbMode"    # Ljava/lang/String;

    .line 368
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrWbMode:Ljava/lang/String;

    .line 369
    return-object p0
.end method

.method public setAmrWbOaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrWbOaPayloadType"    # I

    .line 318
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrWbOaPayloadType:I

    .line 319
    return-object p0
.end method

.method public setAmrWbPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "amrWbPayloadType"    # I

    .line 313
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->amrWbPayloadType:I

    .line 314
    return-object p0
.end method

.method public setAudioAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioAs"    # I

    .line 373
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioAs:I

    .line 374
    return-object p0
.end method

.method public setAudioAvpf(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioAvpf"    # Z

    .line 493
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioAvpf:Z

    .line 494
    return-object p0
.end method

.method public setAudioCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioCodec"    # Ljava/lang/String;

    .line 293
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioCodec:Ljava/lang/String;

    .line 294
    return-object p0
.end method

.method public setAudioPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioPort"    # I

    .line 298
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioPort:I

    .line 299
    return-object p0
.end method

.method public setAudioRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioRr"    # I

    .line 383
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioRr:I

    .line 384
    return-object p0
.end method

.method public setAudioRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioRs"    # I

    .line 378
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioRs:I

    .line 379
    return-object p0
.end method

.method public setAudioRtcpXr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioRtcpXr"    # Z

    .line 573
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioRtcpXr:Z

    .line 574
    return-object p0
.end method

.method public setAudioSrtp(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "audioSrtp"    # Z

    .line 498
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->audioSrtp:Z

    .line 499
    return-object p0
.end method

.method public setDisplayFormat(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "displayFormat"    # Ljava/lang/String;

    .line 413
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->displayFormat:Ljava/lang/String;

    .line 414
    return-object p0
.end method

.method public setDisplayFormatHevc(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "displayFormatHevc"    # Ljava/lang/String;

    .line 418
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->displayFormatHevc:Ljava/lang/String;

    .line 419
    return-object p0
.end method

.method public setDtmfMode(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "dtmfMode"    # I

    .line 583
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->dtmfMode:I

    .line 584
    return-object p0
.end method

.method public setDtmfPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "dtmfPayloadType"    # I

    .line 333
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->dtmfPayloadType:I

    .line 334
    return-object p0
.end method

.method public setDtmfWbPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "dtmfWbPayloadType"    # I

    .line 328
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->dtmfWbPayloadType:I

    .line 329
    return-object p0
.end method

.method public setEnableAvSync(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "enableAvSync"    # Z

    .line 563
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->enableAvSync:Z

    .line 564
    return-object p0
.end method

.method public setEnableEvsCodec(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "enableEvsCodec"    # Z

    .line 588
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->enableEvsCodec:Z

    .line 589
    return-object p0
.end method

.method public setEnableRtcpOnActiveCall(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "enableRtcpOnActiveCall"    # Z

    .line 558
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->enableRtcpOnActiveCall:Z

    .line 559
    return-object p0
.end method

.method public setEnableScr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "enableScr"    # Z

    .line 568
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->enableScr:Z

    .line 569
    return-object p0
.end method

.method public setEvs2ndPayload(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evs2ndPayload"    # I

    .line 658
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evs2ndPayload:I

    .line 659
    return-object p0
.end method

.method public setEvsBandwidthReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBandwidthReceive"    # Ljava/lang/String;

    .line 648
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBandwidthReceive:Ljava/lang/String;

    .line 649
    return-object p0
.end method

.method public setEvsBandwidthReceiveExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBandwidthReceiveExt"    # Ljava/lang/String;

    .line 693
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBandwidthReceiveExt:Ljava/lang/String;

    .line 694
    return-object p0
.end method

.method public setEvsBandwidthSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBandwidthSend"    # Ljava/lang/String;

    .line 643
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBandwidthSend:Ljava/lang/String;

    .line 644
    return-object p0
.end method

.method public setEvsBandwidthSendExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBandwidthSendExt"    # Ljava/lang/String;

    .line 688
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBandwidthSendExt:Ljava/lang/String;

    .line 689
    return-object p0
.end method

.method public setEvsBitRateReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBitRateReceive"    # Ljava/lang/String;

    .line 638
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBitRateReceive:Ljava/lang/String;

    .line 639
    return-object p0
.end method

.method public setEvsBitRateReceiveExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBitRateReceiveExt"    # Ljava/lang/String;

    .line 683
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBitRateReceiveExt:Ljava/lang/String;

    .line 684
    return-object p0
.end method

.method public setEvsBitRateSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBitRateSend"    # Ljava/lang/String;

    .line 633
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBitRateSend:Ljava/lang/String;

    .line 634
    return-object p0
.end method

.method public setEvsBitRateSendExt(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsBitRateSendExt"    # Ljava/lang/String;

    .line 678
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsBitRateSendExt:Ljava/lang/String;

    .line 679
    return-object p0
.end method

.method public setEvsChannelAwareReceive(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsChannelAwareReceive"    # Ljava/lang/String;

    .line 623
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsChannelAwareReceive:Ljava/lang/String;

    .line 624
    return-object p0
.end method

.method public setEvsChannelRecv(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsChannelRecv"    # Ljava/lang/String;

    .line 618
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsChannelRecv:Ljava/lang/String;

    .line 619
    return-object p0
.end method

.method public setEvsChannelSend(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsChannelSend"    # Ljava/lang/String;

    .line 613
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsChannelSend:Ljava/lang/String;

    .line 614
    return-object p0
.end method

.method public setEvsCodecModeRequest(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsCodecModeRequest"    # Ljava/lang/String;

    .line 628
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsCodecModeRequest:Ljava/lang/String;

    .line 629
    return-object p0
.end method

.method public setEvsDefaultBandwidth(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsDefaultBandwidth"    # Ljava/lang/String;

    .line 663
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsDefaultBandwidth:Ljava/lang/String;

    .line 664
    return-object p0
.end method

.method public setEvsDefaultBitrate(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsDefaultBitrate"    # Ljava/lang/String;

    .line 668
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsDefaultBitrate:Ljava/lang/String;

    .line 669
    return-object p0
.end method

.method public setEvsDiscontinuousTransmission(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsDiscontinuousTransmission"    # Ljava/lang/String;

    .line 593
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsDiscontinuousTransmission:Ljava/lang/String;

    .line 594
    return-object p0
.end method

.method public setEvsDtxRecv(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsDtxRecv"    # Ljava/lang/String;

    .line 598
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsDtxRecv:Ljava/lang/String;

    .line 599
    return-object p0
.end method

.method public setEvsHeaderFull(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsHeaderFull"    # Ljava/lang/String;

    .line 603
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsHeaderFull:Ljava/lang/String;

    .line 604
    return-object p0
.end method

.method public setEvsLimitedCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsLimitedCodec"    # Ljava/lang/String;

    .line 698
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsLimitedCodec:Ljava/lang/String;

    .line 699
    return-object p0
.end method

.method public setEvsMaxRed(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsMaxRed"    # I

    .line 358
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsMaxRed:I

    .line 359
    return-object p0
.end method

.method public setEvsModeSwitch(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsModeSwitch"    # Ljava/lang/String;

    .line 608
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsModeSwitch:Ljava/lang/String;

    .line 609
    return-object p0
.end method

.method public setEvsPayload(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsPayload"    # I

    .line 653
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsPayload:I

    .line 654
    return-object p0
.end method

.method public setEvsPayloadExt(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "evsPayloadExt"    # I

    .line 673
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->evsPayloadExt:I

    .line 674
    return-object p0
.end method

.method public setFrameRate(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "frameRate"    # I

    .line 408
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->frameRate:I

    .line 409
    return-object p0
.end method

.method public setH263QcifPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h263QcifPayloadType"    # I

    .line 473
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h263QcifPayloadType:I

    .line 474
    return-object p0
.end method

.method public setH264720pLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264720pLPayloadType"    # I

    .line 438
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264720pLPayloadType:I

    .line 439
    return-object p0
.end method

.method public setH264720pPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264720pPayloadType"    # I

    .line 433
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264720pPayloadType:I

    .line 434
    return-object p0
.end method

.method public setH264CifLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264CifLPayloadType"    # I

    .line 468
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264CifLPayloadType:I

    .line 469
    return-object p0
.end method

.method public setH264CifPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264CifPayloadType"    # I

    .line 463
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264CifPayloadType:I

    .line 464
    return-object p0
.end method

.method public setH264QvgaLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264QvgaLPayloadType"    # I

    .line 458
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264QvgaLPayloadType:I

    .line 459
    return-object p0
.end method

.method public setH264QvgaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264QvgaPayloadType"    # I

    .line 453
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264QvgaPayloadType:I

    .line 454
    return-object p0
.end method

.method public setH264VgaLPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264VgaLPayloadType"    # I

    .line 448
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264VgaLPayloadType:I

    .line 449
    return-object p0
.end method

.method public setH264VgaPayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h264VgaPayloadType"    # I

    .line 443
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h264VgaPayloadType:I

    .line 444
    return-object p0
.end method

.method public setH265Hd720PayloadType(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "h265Hd720PayloadType"    # I

    .line 428
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->h265Hd720PayloadType:I

    .line 429
    return-object p0
.end method

.method public setIgnoreRtcpTimeoutOnHoldCall(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "ignoreRtcpTimeoutOnHoldCall"    # Z

    .line 553
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->ignoreRtcpTimeoutOnHoldCall:Z

    .line 554
    return-object p0
.end method

.method public setMaxPTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "maxPTime"    # I

    .line 393
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->maxPTime:I

    .line 394
    return-object p0
.end method

.method public setPTime(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "pTime"    # I

    .line 388
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->pTime:I

    .line 389
    return-object p0
.end method

.method public setPacketizationMode(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "packetizationMode"    # Ljava/lang/String;

    .line 423
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->packetizationMode:Ljava/lang/String;

    .line 424
    return-object p0
.end method

.method public setRtcpTimeout(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "rtcpTimeout"    # I

    .line 548
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->rtcpTimeout:I

    .line 549
    return-object p0
.end method

.method public setRtpTimeout(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "rtpTimeout"    # I

    .line 543
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->rtpTimeout:I

    .line 544
    return-object p0
.end method

.method public setTextAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "textAs"    # I

    .line 528
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->textAs:I

    .line 529
    return-object p0
.end method

.method public setTextAvpf(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "textAvpf"    # Z

    .line 513
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->textAvpf:Z

    .line 514
    return-object p0
.end method

.method public setTextRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "textRr"    # I

    .line 538
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->textRr:I

    .line 539
    return-object p0
.end method

.method public setTextRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "textRs"    # I

    .line 533
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->textRs:I

    .line 534
    return-object p0
.end method

.method public setTextSrtp(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "textSrtp"    # Z

    .line 518
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->textSrtp:Z

    .line 519
    return-object p0
.end method

.method public setVideoAs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoAs"    # I

    .line 478
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoAs:I

    .line 479
    return-object p0
.end method

.method public setVideoAvpf(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoAvpf"    # Z

    .line 503
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoAvpf:Z

    .line 504
    return-object p0
.end method

.method public setVideoCapabilities(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoCapabilities"    # Z

    .line 523
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoCapabilities:Z

    .line 524
    return-object p0
.end method

.method public setVideoCodec(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoCodec"    # Ljava/lang/String;

    .line 398
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoCodec:Ljava/lang/String;

    .line 399
    return-object p0
.end method

.method public setVideoPort(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoPort"    # I

    .line 403
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoPort:I

    .line 404
    return-object p0
.end method

.method public setVideoRr(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoRr"    # I

    .line 488
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoRr:I

    .line 489
    return-object p0
.end method

.method public setVideoRs(I)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoRs"    # I

    .line 483
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoRs:I

    .line 484
    return-object p0
.end method

.method public setVideoRtcpXr(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoRtcpXr"    # Z

    .line 578
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoRtcpXr:Z

    .line 579
    return-object p0
.end method

.method public setVideoSrtp(Z)Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;
    .locals 0
    .param p1, "videoSrtp"    # Z

    .line 508
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/CallProfile$Builder;->videoSrtp:Z

    .line 509
    return-object p0
.end method
