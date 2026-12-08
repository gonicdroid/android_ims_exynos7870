.class public final Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;
.super Lcom/google/flatbuffers/Table;
.source "RcsConfig.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/google/flatbuffers/Table;-><init>()V

    return-void
.end method

.method public static addConfUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "confUriOffset"    # I

    .line 67
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addDownloadsPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "downloadsPathOffset"    # I

    .line 69
    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addEndUserConfReqId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "endUserConfReqIdOffset"    # I

    .line 73
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addExploderUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "exploderUriOffset"    # I

    .line 71
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addIsAggrImdnSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isAggrImdnSupported"    # Z

    .line 76
    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsConfSubscribeEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isConfSubscribeEnabled"    # Z

    .line 70
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addIsMsrpCema(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "isMsrpCema"    # Z

    .line 68
    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static addPagerModeSizeLimit(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "pagerModeSizeLimit"    # J

    .line 72
    long-to-int v0, p1

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRcsFtChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "rcsFtChunkSize"    # J

    .line 65
    long-to-int v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addRcsIshChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V
    .locals 3
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "rcsIshChunkSize"    # J

    .line 66
    long-to-int v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->addInt(III)V

    return-void
.end method

.method public static addSuspendUser(Lcom/google/flatbuffers/FlatBufferBuilder;I)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "suspendUserOffset"    # I

    .line 74
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addOffset(III)V

    return-void
.end method

.method public static addUseMsrpDiscardPort(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V
    .locals 2
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "useMsrpDiscardPort"    # Z

    .line 75
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->addBoolean(IZZ)V

    return-void
.end method

.method public static createRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;JJIZIZIJIIZZ)I
    .locals 15
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;
    .param p1, "rcs_ft_chunk_size"    # J
    .param p3, "rcs_ish_chunk_size"    # J
    .param p5, "conf_uriOffset"    # I
    .param p6, "is_msrp_cema"    # Z
    .param p7, "downloads_pathOffset"    # I
    .param p8, "is_conf_subscribe_enabled"    # Z
    .param p9, "exploder_uriOffset"    # I
    .param p10, "pager_mode_size_limit"    # J
    .param p12, "end_user_conf_req_idOffset"    # I
    .param p13, "suspend_userOffset"    # I
    .param p14, "use_msrp_discard_port"    # Z
    .param p15, "is_aggr_imdn_supported"    # Z

    .line 48
    move-object v0, p0

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    .line 49
    move/from16 v1, p13

    invoke-static {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addSuspendUser(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 50
    move/from16 v2, p12

    invoke-static {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addEndUserConfReqId(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 51
    move-wide/from16 v3, p10

    invoke-static {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addPagerModeSizeLimit(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 52
    move/from16 v5, p9

    invoke-static {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addExploderUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 53
    move/from16 v6, p7

    invoke-static {p0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addDownloadsPath(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 54
    move/from16 v7, p5

    invoke-static {p0, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addConfUri(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 55
    move-wide/from16 v8, p3

    invoke-static {p0, v8, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addRcsIshChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 56
    invoke-static/range {p0 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addRcsFtChunkSize(Lcom/google/flatbuffers/FlatBufferBuilder;J)V

    .line 57
    move/from16 v10, p15

    invoke-static {p0, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsAggrImdnSupported(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 58
    move/from16 v11, p14

    invoke-static {p0, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addUseMsrpDiscardPort(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 59
    move/from16 v12, p8

    invoke-static {p0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsConfSubscribeEnabled(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 60
    move/from16 v13, p6

    invoke-static {p0, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->addIsMsrpCema(Lcom/google/flatbuffers/FlatBufferBuilder;Z)V

    .line 61
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->endRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v14

    return v14
.end method

.method public static endRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)I
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 78
    invoke-virtual {p0}, Lcom/google/flatbuffers/FlatBufferBuilder;->endObject()I

    move-result v0

    .line 79
    .local v0, "o":I
    return v0
.end method

.method public static getRootAsRcsConfig(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;
    .locals 1
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;-><init>()V

    invoke-static {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->getRootAsRcsConfig(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;

    move-result-object v0

    return-object v0
.end method

.method public static getRootAsRcsConfig(Ljava/nio/ByteBuffer;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;
    .locals 2
    .param p0, "_bb"    # Ljava/nio/ByteBuffer;
    .param p1, "obj"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;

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

    invoke-virtual {p1, v0, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;

    move-result-object v0

    return-object v0
.end method

.method public static startRcsConfig(Lcom/google/flatbuffers/FlatBufferBuilder;)V
    .locals 1
    .param p0, "builder"    # Lcom/google/flatbuffers/FlatBufferBuilder;

    .line 64
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->startObject(I)V

    return-void
.end method


# virtual methods
.method public __assign(ILjava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__init(ILjava/nio/ByteBuffer;)V

    return-object p0
.end method

.method public __init(ILjava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "_i"    # I
    .param p2, "_bb"    # Ljava/nio/ByteBuffer;

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public confUri()Ljava/lang/String;
    .locals 2

    .line 19
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public confUriAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 20
    const/16 v0, 0x8

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public downloadsPath()Ljava/lang/String;
    .locals 2

    .line 22
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public downloadsPathAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 23
    const/16 v0, 0xc

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public endUserConfReqId()Ljava/lang/String;
    .locals 2

    .line 28
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public endUserConfReqIdAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 29
    const/16 v0, 0x14

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public exploderUri()Ljava/lang/String;
    .locals 2

    .line 25
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public exploderUriAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 26
    const/16 v0, 0x10

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public isAggrImdnSupported()Z
    .locals 4

    .line 33
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isConfSubscribeEnabled()Z
    .locals 4

    .line 24
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isMsrpCema()Z
    .locals 4

    .line 21
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public pagerModeSizeLimit()J
    .locals 5

    .line 27
    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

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

.method public rcsFtChunkSize()J
    .locals 5

    .line 17
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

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

.method public rcsIshChunkSize()J
    .locals 5

    .line 18
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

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

.method public suspendUser()Ljava/lang/String;
    .locals 2

    .line 30
    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    if-eqz v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__string(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public suspendUserAsByteBuffer()Ljava/nio/ByteBuffer;
    .locals 2

    .line 31
    const/16 v0, 0x16

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__vector_as_bytebuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public useMsrpDiscardPort()Z
    .locals 4

    .line 32
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->__offset(I)I

    move-result v0

    .local v0, "o":I
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Request_/RequestUpdateCommonConfig_/RcsConfig;->bb_pos:I

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
