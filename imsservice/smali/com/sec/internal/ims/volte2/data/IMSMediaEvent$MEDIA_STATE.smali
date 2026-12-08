.class public final enum Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;
.super Ljava/lang/Enum;
.source "IMSMediaEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MEDIA_STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CALL_DOWNGRADED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_EVENT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_FIRST_FRAME_READY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAPTURE_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CAPTURE_SUCCEEDED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum CHANGE_PEER_DIMENSION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum NO_FAR_FRAME:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_START_FAILURE_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_ATTEMPTED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_AVAILABLE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_CALL_ESTABLISHED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_HELD:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_HOLD_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_ORIENTATION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_RESUMED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_RESUME_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_RTCP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_RTP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

.field public static final enum VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 30
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v1, 0x0

    const-string v2, "NOT_INITIALIZED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v2, 0x1

    const-string v3, "CAPTURE_SUCCEEDED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_SUCCEEDED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 41
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v3, 0x2

    const-string v4, "CAPTURE_FAILED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v4, 0x3

    const-string v5, "CAMERA_EVENT"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_EVENT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 50
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v5, 0x4

    const-string v6, "VIDEO_HELD"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HELD:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v6, 0x5

    const-string v7, "VIDEO_RESUMED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUMED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 59
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v7, 0x6

    const-string v8, "VIDEO_AVAILABLE"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_AVAILABLE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 64
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/4 v8, 0x7

    const-string v9, "VIDEO_ORIENTATION"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_ORIENTATION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 68
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v9, 0x8

    const-string v10, "CAMERA_FIRST_FRAME_READY"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_FIRST_FRAME_READY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 70
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v10, 0x9

    const-string v11, "VIDEO_CALL_ESTABLISHED"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_CALL_ESTABLISHED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v11, 0xa

    const-string v12, "VIDEO_RTP_TIMEOUT"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v12, 0xb

    const-string v13, "VIDEO_RTCP_TIMEOUT"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTCP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 75
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v13, 0xc

    const-string v14, "CAMERA_SWITCH_SUCCESS"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 76
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v14, 0xd

    const-string v15, "CAMERA_SWITCH_FAIL"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 78
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v15, 0xe

    const-string v14, "VIDEO_POOR_QUALITY"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 79
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_FAIR_QUALITY"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 80
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_GOOD_QUALITY"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 81
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_VERYPOOR_QUALITY"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_MAX_QUALITY"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CALL_DOWNGRADED"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CALL_DOWNGRADED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_HOLD_FAILED"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HOLD_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 90
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_RESUME_FAILED"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUME_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 91
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CAMERA_START_FAIL"

    const/16 v15, 0x16

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 93
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CAMERA_START_SUCCESS"

    const/16 v15, 0x17

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 94
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CAMERA_STOP_SUCCESS"

    const/16 v15, 0x18

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 96
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "NO_FAR_FRAME"

    const/16 v15, 0x19

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NO_FAR_FRAME:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 99
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "VIDEO_ATTEMPTED"

    const/16 v15, 0x1a

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_ATTEMPTED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 101
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CHANGE_PEER_DIMENSION"

    const/16 v15, 0x1b

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CHANGE_PEER_DIMENSION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 103
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "CAMERA_DISABLED_ERROR"

    const/16 v15, 0x1c

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 105
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_START_SUCCESS"

    const/16 v15, 0x1d

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 106
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_START_FAILURE"

    const/16 v15, 0x1e

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 107
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_START_FAILURE_NO_SPACE"

    const/16 v15, 0x1f

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 108
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_STOP_SUCCESS"

    const/16 v15, 0x20

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 109
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_STOP_FAILURE"

    const/16 v15, 0x21

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 110
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "RECORD_STOP_NO_SPACE"

    const/16 v15, 0x22

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 112
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "EMOJI_START_SUCCESS"

    const/16 v15, 0x23

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 113
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "EMOJI_START_FAILURE"

    const/16 v15, 0x24

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 114
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "EMOJI_STOP_SUCCESS"

    const/16 v15, 0x25

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 115
    new-instance v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const-string v14, "EMOJI_STOP_FAILURE"

    const/16 v15, 0x26

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    .line 29
    const/16 v0, 0x27

    new-array v0, v0, [Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    sget-object v14, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_SUCCEEDED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAPTURE_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_EVENT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HELD:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUMED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_AVAILABLE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_ORIENTATION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_FIRST_FRAME_READY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_CALL_ESTABLISHED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RTCP_TIMEOUT:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_SWITCH_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_POOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_FAIR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_GOOD_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_VERYPOOR_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_MAX_QUALITY:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CALL_DOWNGRADED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_HOLD_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_RESUME_FAILED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_FAIL:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->NO_FAR_FRAME:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->VIDEO_ATTEMPTED:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CHANGE_PEER_DIMENSION:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->CAMERA_DISABLED_ERROR:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_START_FAILURE_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x20

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x21

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->RECORD_STOP_NO_SPACE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x22

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x23

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_START_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x24

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_SUCCESS:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x25

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->EMOJI_STOP_FAILURE:Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    const/16 v2, 0x26

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 29
    const-class v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;
    .locals 1

    .line 29
    sget-object v0, Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/volte2/data/IMSMediaEvent$MEDIA_STATE;

    return-object v0
.end method
