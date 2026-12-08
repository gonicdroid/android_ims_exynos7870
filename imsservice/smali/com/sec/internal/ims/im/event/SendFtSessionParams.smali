.class public Lcom/sec/internal/ims/im/event/SendFtSessionParams;
.super Ljava/lang/Object;
.source "SendFtSessionParams.java"


# instance fields
.field public final mCallback:Landroid/os/Message;

.field public mConfUri:Lcom/sec/ims/util/ImsUri;

.field public mContentType:Ljava/lang/String;

.field public mContributionId:Ljava/lang/String;

.field public mConversationId:Ljava/lang/String;

.field public mDeviceName:Ljava/lang/String;

.field public mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field public mDispositionNotification:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;"
        }
    .end annotation
.end field

.field public mExtraFt:Z

.field public mFileFingerPrint:Ljava/lang/String;

.field public mFileName:Ljava/lang/String;

.field public mFilePath:Ljava/lang/String;

.field public mFileSize:J

.field public mFileTransferID:Ljava/lang/String;

.field public mImdnId:Ljava/lang/String;

.field public mImdnTime:Ljava/util/Date;

.field public mInReplyToContributionId:Ljava/lang/String;

.field public mIsPublicAccountMsg:Z

.field public mIsResuming:Z

.field public mMessageId:I

.field public mOwnImsi:Ljava/lang/String;

.field public mPreferredLine:Lcom/sec/ims/util/ImsUri;

.field public mRecipients:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field public mReliableMessage:Ljava/lang/String;

.field public mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

.field public final mSessionHandleCallback:Landroid/os/Message;

.field public mThumbPath:Ljava/lang/String;

.field public mTimeDuration:I

.field public mTransferredBytes:J

.field public mUserAlias:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Landroid/os/Message;Ljava/util/List;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/sec/internal/ims/im/ImDirection;ZJLjava/util/Set;Ljava/lang/String;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;ILcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;)V
    .locals 16
    .param p1, "messageId"    # I
    .param p2, "contributionId"    # Ljava/lang/String;
    .param p3, "conversationId"    # Ljava/lang/String;
    .param p4, "inReplyToContributionId"    # Ljava/lang/String;
    .param p5, "callback"    # Landroid/os/Message;
    .param p6, "sessionHandleCallback"    # Landroid/os/Message;
    .param p8, "confUri"    # Lcom/sec/ims/util/ImsUri;
    .param p9, "userAlias"    # Ljava/lang/String;
    .param p10, "fileName"    # Ljava/lang/String;
    .param p11, "filePath"    # Ljava/lang/String;
    .param p12, "fileSize"    # J
    .param p14, "contentType"    # Ljava/lang/String;
    .param p15, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p16, "isResuming"    # Z
    .param p17, "transferred"    # J
    .param p20, "imdnId"    # Ljava/lang/String;
    .param p21, "imdnTime"    # Ljava/util/Date;
    .param p22, "fileTransferID"    # Ljava/lang/String;
    .param p23, "thumbnailPath"    # Ljava/lang/String;
    .param p24, "timeDuration"    # I
    .param p25, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p26, "deviceName"    # Ljava/lang/String;
    .param p27, "reliableMessage"    # Ljava/lang/String;
    .param p28, "extraFt"    # Z
    .param p29, "isPublicAccountMsg"    # Z
    .param p30, "fileFingerPrint"    # Ljava/lang/String;
    .param p31, "ownImsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/os/Message;",
            "Landroid/os/Message;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            "ZJ",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Date;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 70
    .local p7, "recipients":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local p19, "dispositionNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mMessageId:I

    .line 71
    move/from16 v1, p1

    iput v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mMessageId:I

    .line 72
    move-object/from16 v2, p3

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConversationId:Ljava/lang/String;

    .line 73
    move-object/from16 v3, p4

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    .line 74
    move-object/from16 v4, p5

    iput-object v4, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mCallback:Landroid/os/Message;

    .line 75
    move-object/from16 v5, p6

    iput-object v5, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mSessionHandleCallback:Landroid/os/Message;

    .line 77
    new-instance v6, Ljava/util/ArrayList;

    move-object/from16 v7, p7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v6, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mRecipients:Ljava/util/List;

    .line 78
    move-object/from16 v6, p8

    iput-object v6, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    .line 79
    move-object/from16 v8, p9

    iput-object v8, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mUserAlias:Ljava/lang/String;

    .line 80
    move-object/from16 v9, p11

    iput-object v9, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFilePath:Ljava/lang/String;

    .line 81
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileName:Ljava/lang/String;

    .line 82
    move-wide/from16 v11, p12

    iput-wide v11, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    .line 83
    move-object/from16 v13, p14

    iput-object v13, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContentType:Ljava/lang/String;

    .line 84
    move-object/from16 v14, p2

    iput-object v14, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContributionId:Ljava/lang/String;

    .line 85
    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 86
    move/from16 v1, p16

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsResuming:Z

    .line 87
    move-wide/from16 v1, p17

    iput-wide v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTransferredBytes:J

    .line 88
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDispositionNotification:Ljava/util/Set;

    .line 89
    move-object/from16 v2, p20

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnId:Ljava/lang/String;

    .line 90
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnTime:Ljava/util/Date;

    .line 91
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileTransferID:Ljava/lang/String;

    .line 92
    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    .line 93
    move/from16 v1, p24

    iput v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTimeDuration:I

    .line 94
    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    .line 95
    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDeviceName:Ljava/lang/String;

    .line 96
    move-object/from16 v1, p27

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReliableMessage:Ljava/lang/String;

    .line 97
    move/from16 v1, p28

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mExtraFt:Z

    .line 98
    move/from16 v1, p29

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsPublicAccountMsg:Z

    .line 99
    move-object/from16 v1, p30

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileFingerPrint:Ljava/lang/String;

    .line 100
    move-object/from16 v1, p31

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mOwnImsi:Ljava/lang/String;

    .line 101
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendFtSessionParams [mMessageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mMessageId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mConversationId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mInReplyToContributionId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mInReplyToContributionId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mRecipients="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mRecipients:Ljava/util/List;

    .line 109
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mConfUri="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mConfUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mUserAlias="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mUserAlias:Ljava/lang/String;

    .line 111
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mFilePath="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFilePath:Ljava/lang/String;

    .line 112
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mFileName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileName:Ljava/lang/String;

    .line 113
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mFileSize="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileSize:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", mContentType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsResuming="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsResuming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mTransferredBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTransferredBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDispositionNotification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDispositionNotification:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileTransferID = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileTransferID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mCallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionHandleCallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mSessionHandleCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mThumbPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mThumbPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mTimeDuration = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mTimeDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPreferredLine = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mPreferredLine:Lcom/sec/ims/util/ImsUri;

    .line 128
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mReliableMessage = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mReliableMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mExtraFt = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mExtraFt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsPublicAccountMsg = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mIsPublicAccountMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mFileFingerPrint = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendFtSessionParams;->mFileFingerPrint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 105
    return-object v0
.end method
