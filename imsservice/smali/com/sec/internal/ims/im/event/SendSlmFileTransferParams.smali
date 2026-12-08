.class public Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;
.super Ljava/lang/Object;
.source "SendSlmFileTransferParams.java"


# instance fields
.field public mCallback:Landroid/os/Message;

.field public mConfUri:Ljava/lang/String;

.field public mContentType:Ljava/lang/String;

.field public mContributionId:Ljava/lang/String;

.field public mConversationId:Ljava/lang/String;

.field public mDeviceName:Ljava/lang/String;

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

.field public mFileName:Ljava/lang/String;

.field public mFilePath:Ljava/lang/String;

.field public mFileSize:J

.field public mImdnMsgId:Ljava/lang/String;

.field public mInReplyToContributionId:Ljava/lang/String;

.field public mIsBroadcastMsg:Z

.field public mMessageId:I

.field public mOwnImsi:Ljava/lang/String;

.field public mPrefUri:Lcom/sec/ims/util/ImsUri;

.field public mRecipients:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field public mReliableMessage:Ljava/lang/String;

.field public mSdpContentType:Ljava/lang/String;

.field public mUserAlias:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/util/Set;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Landroid/os/Message;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 16
    .param p1, "messageId"    # I
    .param p3, "confUri"    # Ljava/lang/String;
    .param p4, "userAlias"    # Ljava/lang/String;
    .param p5, "fileName"    # Ljava/lang/String;
    .param p6, "filePath"    # Ljava/lang/String;
    .param p7, "fileSize"    # J
    .param p9, "contentType"    # Ljava/lang/String;
    .param p10, "sdpContentType"    # Ljava/lang/String;
    .param p11, "contributionId"    # Ljava/lang/String;
    .param p12, "conversationId"    # Ljava/lang/String;
    .param p13, "inReplyToContributionId"    # Ljava/lang/String;
    .param p14, "imdnMsgId"    # Ljava/lang/String;
    .param p16, "callback"    # Landroid/os/Message;
    .param p17, "prefUri"    # Lcom/sec/ims/util/ImsUri;
    .param p18, "isBroadcastMsg"    # Z
    .param p19, "deviceName"    # Ljava/lang/String;
    .param p20, "reliableMessage"    # Ljava/lang/String;
    .param p21, "extraFt"    # Z
    .param p22, "ownImsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Landroid/os/Message;",
            "Lcom/sec/ims/util/ImsUri;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 51
    .local p2, "recipients":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .local p15, "dispNotifType":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v1, -0x1

    iput v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mMessageId:I

    .line 52
    move/from16 v1, p1

    iput v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mMessageId:I

    .line 53
    move-object/from16 v2, p2

    iput-object v2, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mRecipients:Ljava/util/Set;

    .line 54
    move-object/from16 v3, p3

    iput-object v3, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConfUri:Ljava/lang/String;

    .line 55
    move-object/from16 v4, p4

    iput-object v4, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mUserAlias:Ljava/lang/String;

    .line 56
    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileName:Ljava/lang/String;

    .line 57
    move-object/from16 v6, p6

    iput-object v6, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFilePath:Ljava/lang/String;

    .line 58
    move-wide/from16 v7, p7

    iput-wide v7, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileSize:J

    .line 59
    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContentType:Ljava/lang/String;

    .line 60
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mSdpContentType:Ljava/lang/String;

    .line 61
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContributionId:Ljava/lang/String;

    .line 62
    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConversationId:Ljava/lang/String;

    .line 63
    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mInReplyToContributionId:Ljava/lang/String;

    .line 64
    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mImdnMsgId:Ljava/lang/String;

    .line 65
    move-object/from16 v15, p15

    iput-object v15, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDispositionNotification:Ljava/util/Set;

    .line 66
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    .line 67
    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    .line 68
    move/from16 v1, p18

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mIsBroadcastMsg:Z

    .line 69
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDeviceName:Ljava/lang/String;

    .line 70
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mReliableMessage:Ljava/lang/String;

    .line 71
    move/from16 v1, p21

    iput-boolean v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mExtraFt:Z

    .line 72
    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mOwnImsi:Ljava/lang/String;

    .line 73
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SendSlmFileTransferParams [mMessageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mMessageId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRecipients="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mRecipients:Ljava/util/Set;

    .line 78
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mConfUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConfUri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUserAlias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mUserAlias:Ljava/lang/String;

    .line 80
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileName:Ljava/lang/String;

    .line 81
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFilePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFilePath:Ljava/lang/String;

    .line 82
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFileSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mFileSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSdpContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mSdpContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mConversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mInReplyToContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mInReplyToContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mImdnMsgId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mImdnMsgId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDispositionNotification="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDispositionNotification:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCallback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPrefUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mPrefUri:Lcom/sec/ims/util/ImsUri;

    .line 92
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsBroadcastMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mIsBroadcastMsg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mReliableMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mReliableMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mExtraFt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;->mExtraFt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 77
    return-object v0
.end method
