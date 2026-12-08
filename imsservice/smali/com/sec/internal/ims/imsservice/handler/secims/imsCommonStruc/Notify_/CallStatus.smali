.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
.super Lcom/google/flatbuffers/Table;
.source "CallStatus.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/google/flatbuffers/Table;-><init>()V

    return-void
.end method

.method public static addAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "additionalContentsOffset"    # I

    .line 132
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addAlertInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "alertInfoOffset"    # I

    .line 147
    const/16 v0, 0x17

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addAudioCodecName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "audioCodecNameOffset"    # I

    .line 131
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addAudioEarlyMediaDir(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "audioEarlyMediaDir"    # J

    .line 153
    long-to-int v0, p1

    const/16 v1, 0x1d

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addAudioRxTrackId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "audioRxTrackId"    # J

    .line 150
    long-to-int v0, p1

    const/16 v1, 0x1a

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "callType"    # I

    .line 126
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addCmcCallTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "cmcCallTimeOffset"    # I

    .line 151
    const/16 v0, 0x1b

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addCmcDeviceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "cmcDeviceIdOffset"    # I

    .line 148
    const/16 v0, 0x18

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addConferenceSupport(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "conferenceSupportOffset"    # I

    .line 135
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addCvoEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "cvoEnabled"    # Z

    .line 146
    const/16 v0, 0x16

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addFeatureCaps(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "featureCapsOffset"    # I

    .line 152
    const/16 v0, 0x1c

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "handle"    # J

    .line 124
    long-to-int v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addHeight(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "height"    # J

    .line 134
    long-to-int v0, p1

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addHistoryInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "historyInfoOffset"    # I

    .line 145
    const/16 v0, 0x15

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addIsFocus(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isFocus"    # Z

    .line 136
    const/16 v0, 0xc

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addLocalHoldTone(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "localHoldTone"    # Z

    .line 144
    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addLocalVideoRtcpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "localVideoRtcpPort"    # J

    .line 139
    long-to-int v0, p1

    const/16 v1, 0xf

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addLocalVideoRtpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "localVideoRtpPort"    # J

    .line 138
    long-to-int v0, p1

    const/16 v1, 0xe

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addReasonPhrase(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "reasonPhraseOffset"    # I

    .line 129
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addRemoteMmtelCapa(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "remoteMmtelCapa"    # Z

    .line 137
    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addRemoteVideoCapa(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "remoteVideoCapa"    # Z

    .line 130
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addRemoteVideoRtcpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "remoteVideoRtcpPort"    # J

    .line 141
    long-to-int v0, p1

    const/16 v1, 0x11

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRemoteVideoRtpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "remoteVideoRtpPort"    # J

    .line 140
    long-to-int v0, p1

    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRetryAfter(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "retryAfter"    # J

    .line 143
    long-to-int v0, p1

    const/16 v1, 0x13

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addServiceUrn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "serviceUrnOffset"    # I

    .line 142
    const/16 v0, 0x12

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "session"    # J

    .line 125
    long-to-int v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addState(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "state"    # I

    .line 127
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addStatusCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "statusCode"    # J

    .line 128
    long-to-int v0, p1

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addVideoCrbtType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "videoCrbtType"    # J

    .line 149
    long-to-int v0, p1

    const/16 v1, 0x19

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addWidth(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "width"    # J

    .line 133
    long-to-int v0, p1

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static createCallStatus(Lcom/google/flatbuffers/FlatBufferBuilder;JJIIJIZIIJJIZZJJJJIJZIZIIJJIIJ)I
    .locals 17
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "handle"    # J
    .param p3, "session"    # J
    .param p5, "call_type"    # I
    .param p6, "state"    # I
    .param p7, "status_code"    # J
    .param p9, "reason_phraseOffset"    # I
    .param p10, "remote_video_capa"    # Z
    .param p11, "audio_codec_nameOffset"    # I
    .param p12, "additional_contentsOffset"    # I
    .param p13, "width"    # J
    .param p15, "height"    # J
    .param p17, "conference_supportOffset"    # I
    .param p18, "is_focus"    # Z
    .param p19, "remote_mmtel_capa"    # Z
    .param p20, "local_video_rtp_port"    # J
    .param p22, "local_video_rtcp_port"    # J
    .param p24, "remote_video_rtp_port"    # J
    .param p26, "remote_video_rtcp_port"    # J
    .param p28, "service_urnOffset"    # I
    .param p29, "retry_after"    # J
    .param p31, "local_hold_tone"    # Z
    .param p32, "history_infoOffset"    # I
    .param p33, "cvo_enabled"    # Z
    .param p34, "alert_infoOffset"    # I
    .param p35, "cmc_device_idOffset"    # I
    .param p36, "video_crbt_type"    # J
    .param p38, "audio_rx_track_id"    # J
    .param p40, "cmc_call_timeOffset"    # I
    .param p41, "feature_capsOffset"    # I
    .param p42, "audio_early_media_dir"    # J

    .line 89
    move-object/from16 v0, p0

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    .line 90
    move-wide/from16 v1, p42

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addAudioEarlyMediaDir(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 91
    move/from16 v3, p41

    invoke-static {v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addFeatureCaps(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 92
    move/from16 v4, p40

    invoke-static {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addCmcCallTime(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 93
    move-wide/from16 v5, p38

    invoke-static {v0, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addAudioRxTrackId(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 94
    move-wide/from16 v7, p36

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addVideoCrbtType(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 95
    move/from16 v9, p35

    invoke-static {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addCmcDeviceId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 96
    move/from16 v10, p34

    invoke-static {v0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addAlertInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 97
    move/from16 v11, p32

    invoke-static {v0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addHistoryInfo(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 98
    move-wide/from16 v12, p29

    invoke-static {v0, v12, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addRetryAfter(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 99
    move/from16 v14, p28

    invoke-static {v0, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addServiceUrn(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 100
    move-wide/from16 v1, p26

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addRemoteVideoRtcpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 101
    move-wide/from16 v1, p24

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addRemoteVideoRtpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 102
    move-wide/from16 v1, p22

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addLocalVideoRtcpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 103
    move-wide/from16 v1, p20

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addLocalVideoRtpPort(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 104
    move/from16 v15, p17

    invoke-static {v0, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addConferenceSupport(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 105
    move-wide/from16 v1, p15

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addHeight(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 106
    move-wide/from16 v1, p13

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addWidth(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 107
    move/from16 v1, p12

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 108
    move/from16 v2, p11

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addAudioCodecName(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 109
    move/from16 v1, p9

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addReasonPhrase(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 110
    move-wide/from16 v1, p7

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addStatusCode(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 111
    move/from16 v1, p6

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addState(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 112
    move/from16 v2, p5

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addCallType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 113
    move-wide/from16 v1, p3

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addSession(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 114
    invoke-static/range {p0 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addHandle(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 115
    move/from16 v1, p33

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addCvoEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 116
    move/from16 v2, p31

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addLocalHoldTone(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 117
    move/from16 v1, p19

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addRemoteMmtelCapa(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 118
    move/from16 v1, p18

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addIsFocus(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 119
    move/from16 v1, p10

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->addRemoteVideoCapa(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 120
    invoke-static/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->endCallStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v16

    return v16
.end method

.method public static endCallStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 155
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endObject()I

    move-result v0

    .line 156
    .local v0, "o":I
    return v0
.end method

.method public static getRootAsCallStatus(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    .locals 1
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;-><init>()V

    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->getRootAsCallStatus(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    move-result-object v0

    return-object v0
.end method

.method public static getRootAsCallStatus(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    .locals 2
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;
    .param p1, "obj"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    .line 13
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    move-result-object v0

    return-object v0
.end method

.method public static startCallStatus(Lcom/google/flatbuffers/FlatBufferBuilder;)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 123
    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    return-void
.end method


# virtual methods
.method public __assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__init(ILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public __init(ILjava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .locals 1

    .line 27
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;-><init>()V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v0

    return-object v0
.end method

.method public additionalContents(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .locals 3
    .param p1, "obj"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    .line 28
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__indirect(I)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->__assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public alertInfo()Ljava/lang/String;
    .locals 2

    .line 46
    const/16 v0, 0x32

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public alertInfoAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 47
    const/16 v0, 0x32

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public audioCodecName()Ljava/lang/String;
    .locals 2

    .line 25
    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public audioCodecNameAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 26
    const/16 v0, 0x12

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public audioEarlyMediaDir()J
    .locals 5

    .line 56
    const/16 v0, 0x3e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public audioRxTrackId()J
    .locals 5

    .line 51
    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public callType()I
    .locals 3

    .line 19
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public cmcCallTime()Ljava/lang/String;
    .locals 2

    .line 52
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public cmcCallTimeAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 53
    const/16 v0, 0x3a

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public cmcDeviceId()Ljava/lang/String;
    .locals 2

    .line 48
    const/16 v0, 0x34

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public cmcDeviceIdAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 49
    const/16 v0, 0x34

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public conferenceSupport()Ljava/lang/String;
    .locals 2

    .line 31
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public conferenceSupportAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 32
    const/16 v0, 0x1a

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public cvoEnabled()Z
    .locals 4

    .line 45
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public featureCaps()Ljava/lang/String;
    .locals 2

    .line 54
    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public featureCapsAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 55
    const/16 v0, 0x3c

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public handle()J
    .locals 5

    .line 17
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public height()J
    .locals 5

    .line 30
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public historyInfo()Ljava/lang/String;
    .locals 2

    .line 43
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public historyInfoAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 44
    const/16 v0, 0x2e

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public isFocus()Z
    .locals 4

    .line 33
    const/16 v0, 0x1c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public localHoldTone()Z
    .locals 4

    .line 42
    const/16 v0, 0x2c

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public localVideoRtcpPort()J
    .locals 5

    .line 36
    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public localVideoRtpPort()J
    .locals 5

    .line 35
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public reasonPhrase()Ljava/lang/String;
    .locals 2

    .line 22
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public reasonPhraseAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 23
    const/16 v0, 0xe

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public remoteMmtelCapa()Z
    .locals 4

    .line 34
    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public remoteVideoCapa()Z
    .locals 4

    .line 24
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public remoteVideoRtcpPort()J
    .locals 5

    .line 38
    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public remoteVideoRtpPort()J
    .locals 5

    .line 37
    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public retryAfter()J
    .locals 5

    .line 41
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public serviceUrn()Ljava/lang/String;
    .locals 2

    .line 39
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public serviceUrnAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 40
    const/16 v0, 0x28

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public session()J
    .locals 5

    .line 18
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public state()I
    .locals 3

    .line 20
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public statusCode()J
    .locals 5

    .line 21
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public videoCrbtType()J
    .locals 5

    .line 50
    const/16 v0, 0x36

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method

.method public width()J
    .locals 5

    .line 29
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->bb_pos:I

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x0

    :goto_0
    return-wide v1
.end method
