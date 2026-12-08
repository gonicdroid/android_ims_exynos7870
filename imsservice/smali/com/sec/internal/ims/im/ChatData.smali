.class public Lcom/sec/internal/ims/im/ChatData;
.super Ljava/util/Observable;
.source "ChatData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/ChatData$State;,
        Lcom/sec/internal/ims/im/ChatData$ChatType;
    }
.end annotation


# instance fields
.field private final mChatId:Ljava/lang/String;

.field private mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

.field private mContributionId:Ljava/lang/String;

.field private mConversationId:Ljava/lang/String;

.field private mDirection:Lcom/sec/internal/ims/im/ImDirection;

.field private mIconData:Lcom/sec/internal/ims/im/ImIconData;

.field private final mIconPath:Ljava/lang/String;

.field private mId:I

.field private mInsertedTimeStamp:J

.field private mIsChatbotRole:Z

.field private mIsIconUpdateRequiredOnSessionEstablished:Z

.field private mIsMuted:Z

.field private mIsReusable:Z

.field private final mMaxParticipantCount:I

.field private mOwnGroupAlias:Ljava/lang/String;

.field private mOwnIMSI:Ljava/lang/String;

.field private mOwnNumber:Ljava/lang/String;

.field private mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

.field private mSessionUri:Lcom/sec/ims/util/ImsUri;

.field private mState:Lcom/sec/internal/ims/im/ChatData$State;

.field private mSubject:Ljava/lang/String;

.field private mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ChatData$State;Ljava/lang/String;ZILcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;ZJLjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Z)V
    .locals 18
    .param p1, "id"    # I
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "ownNumber"    # Ljava/lang/String;
    .param p4, "alias"    # Ljava/lang/String;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "state"    # Lcom/sec/internal/ims/im/ChatData$State;
    .param p7, "subject"    # Ljava/lang/String;
    .param p8, "isMuted"    # Z
    .param p9, "maxParticipantCount"    # I
    .param p10, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p11, "conversationId"    # Ljava/lang/String;
    .param p12, "contributionId"    # Ljava/lang/String;
    .param p13, "sessionUri"    # Lcom/sec/ims/util/ImsUri;
    .param p14, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;
    .param p15, "isReusable"    # Z
    .param p16, "timeStamp"    # J
    .param p18, "ownIMSI"    # Ljava/lang/String;
    .param p19, "subjectParticipant"    # Lcom/sec/ims/util/ImsUri;
    .param p20, "subjectTimestamp"    # Ljava/util/Date;
    .param p21, "iconPath"    # Ljava/lang/String;
    .param p22, "iconParticipant"    # Lcom/sec/ims/util/ImsUri;
    .param p23, "iconTimestamp"    # Ljava/util/Date;
    .param p24, "iconUri"    # Ljava/lang/String;
    .param p25, "isChatbotRole"    # Z

    .line 85
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p19

    move-object/from16 v3, p20

    move-object/from16 v10, p21

    invoke-direct/range {p0 .. p0}, Ljava/util/Observable;-><init>()V

    .line 27
    sget-object v4, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    iput-object v4, v0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 28
    sget-object v4, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    iput-object v4, v0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    .line 47
    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    .line 86
    move/from16 v11, p1

    iput v11, v0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    .line 87
    move-object/from16 v12, p2

    iput-object v12, v0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    .line 88
    move-object/from16 v13, p3

    iput-object v13, v0, Lcom/sec/internal/ims/im/ChatData;->mOwnNumber:Ljava/lang/String;

    .line 89
    move-object/from16 v14, p4

    iput-object v14, v0, Lcom/sec/internal/ims/im/ChatData;->mOwnGroupAlias:Ljava/lang/String;

    .line 90
    move-object/from16 v15, p5

    iput-object v15, v0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 91
    move-object/from16 v9, p6

    iput-object v9, v0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    .line 92
    iput-object v1, v0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    .line 93
    move/from16 v8, p8

    iput-boolean v8, v0, Lcom/sec/internal/ims/im/ChatData;->mIsMuted:Z

    .line 94
    move/from16 v7, p9

    iput v7, v0, Lcom/sec/internal/ims/im/ChatData;->mMaxParticipantCount:I

    .line 95
    move-object/from16 v6, p10

    iput-object v6, v0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 96
    move-object/from16 v5, p11

    iput-object v5, v0, Lcom/sec/internal/ims/im/ChatData;->mConversationId:Ljava/lang/String;

    .line 97
    move-object/from16 v4, p12

    iput-object v4, v0, Lcom/sec/internal/ims/im/ChatData;->mContributionId:Ljava/lang/String;

    .line 98
    move-object/from16 v11, p13

    iput-object v11, v0, Lcom/sec/internal/ims/im/ChatData;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 99
    move-object/from16 v11, p14

    iput-object v11, v0, Lcom/sec/internal/ims/im/ChatData;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 100
    move/from16 v11, p15

    iput-boolean v11, v0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    .line 101
    move-wide/from16 v11, p16

    iput-wide v11, v0, Lcom/sec/internal/ims/im/ChatData;->mInsertedTimeStamp:J

    .line 102
    move-object/from16 v11, p18

    iput-object v11, v0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    .line 103
    iput-object v10, v0, Lcom/sec/internal/ims/im/ChatData;->mIconPath:Ljava/lang/String;

    .line 104
    move/from16 v12, p25

    iput-boolean v12, v0, Lcom/sec/internal/ims/im/ChatData;->mIsChatbotRole:Z

    .line 106
    if-nez v1, :cond_0

    if-nez v2, :cond_0

    if-eqz v3, :cond_1

    .line 107
    :cond_0
    new-instance v4, Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-direct {v4, v1, v2, v3}, Lcom/sec/internal/ims/im/ImSubjectData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    iput-object v4, v0, Lcom/sec/internal/ims/im/ChatData;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    .line 110
    :cond_1
    if-nez v10, :cond_2

    if-nez p22, :cond_2

    if-eqz p23, :cond_4

    .line 111
    :cond_2
    new-instance v4, Lcom/sec/internal/ims/im/ImIconData;

    if-nez p24, :cond_3

    .line 112
    sget-object v16, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_FILE:Lcom/sec/internal/ims/im/ImIconData$IconType;

    goto :goto_0

    :cond_3
    sget-object v16, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    :goto_0
    move-object/from16 v17, v4

    move-object/from16 v5, v16

    move-object/from16 v6, p22

    move-object/from16 v7, p23

    move-object/from16 v8, p21

    move-object/from16 v9, p24

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/im/ImIconData;-><init>(Lcom/sec/internal/ims/im/ImIconData$IconType;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v0, Lcom/sec/internal/ims/im/ChatData;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    .line 115
    :cond_4
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "ownNumber"    # Ljava/lang/String;
    .param p3, "alias"    # Ljava/lang/String;
    .param p4, "subject"    # Ljava/lang/String;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p7, "conversationId"    # Ljava/lang/String;
    .param p8, "contributionId"    # Ljava/lang/String;
    .param p9, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;
    .param p10, "ownIMSI"    # Ljava/lang/String;
    .param p11, "iconPath"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    .line 27
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 28
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    .line 47
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    .line 59
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    .line 60
    iput-object p5, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 61
    iput-object p2, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnNumber:Ljava/lang/String;

    .line 62
    iput-object p3, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnGroupAlias:Ljava/lang/String;

    .line 63
    iput-object p4, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    .line 64
    iput-object p11, p0, Lcom/sec/internal/ims/im/ChatData;->mIconPath:Ljava/lang/String;

    .line 65
    const/16 v0, 0x64

    iput v0, p0, Lcom/sec/internal/ims/im/ChatData;->mMaxParticipantCount:I

    .line 66
    iput-object p6, p0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 67
    iput-object p7, p0, Lcom/sec/internal/ims/im/ChatData;->mConversationId:Ljava/lang/String;

    .line 68
    iput-object p8, p0, Lcom/sec/internal/ims/im/ChatData;->mContributionId:Ljava/lang/String;

    .line 69
    iput-object p9, p0, Lcom/sec/internal/ims/im/ChatData;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/im/ChatData;->mInsertedTimeStamp:J

    .line 71
    iput-object p10, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    .line 73
    if-eqz p4, :cond_0

    .line 74
    new-instance v0, Lcom/sec/internal/ims/im/ImSubjectData;

    const/4 v1, 0x0

    invoke-direct {v0, p4, v1, v1}, Lcom/sec/internal/ims/im/ImSubjectData;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    .line 76
    :cond_0
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 475
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 476
    return v0

    .line 478
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 479
    return v1

    .line 481
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 482
    return v1

    .line 484
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/ChatData;

    .line 485
    .local v2, "other":Lcom/sec/internal/ims/im/ChatData;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 486
    iget-object v3, v2, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 487
    return v1

    .line 489
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 490
    return v1

    .line 492
    :cond_4
    iget v3, p0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    iget v4, v2, Lcom/sec/internal/ims/im/ChatData;->mId:I

    if-ne v3, v4, :cond_5

    goto :goto_0

    :cond_5
    move v0, v1

    :goto_0
    return v0
.end method

.method public getChatId()Ljava/lang/String;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method public getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    return-object v0
.end method

.method public getContributionId()Ljava/lang/String;
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mContributionId:Ljava/lang/String;

    return-object v0
.end method

.method public getConversationId()Ljava/lang/String;
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mConversationId:Ljava/lang/String;

    return-object v0
.end method

.method public getDirection()Lcom/sec/internal/ims/im/ImDirection;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    return-object v0
.end method

.method public getIconData()Lcom/sec/internal/ims/im/ImIconData;
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    return-object v0
.end method

.method public getIconPath()Ljava/lang/String;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIconPath:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 198
    iget v0, p0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    return v0
.end method

.method public getMaxParticipantsCount()I
    .locals 1

    .line 441
    iget v0, p0, Lcom/sec/internal/ims/im/ChatData;->mMaxParticipantCount:I

    return v0
.end method

.method public getOwnGroupAlias()Ljava/lang/String;
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnGroupAlias:Ljava/lang/String;

    return-object v0
.end method

.method public getOwnIMSI()Ljava/lang/String;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    return-object v0
.end method

.method public getOwnPhoneNum()Ljava/lang/String;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnNumber:Ljava/lang/String;

    return-object v0
.end method

.method public getPreferredUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getSessionUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getState()Lcom/sec/internal/ims/im/ChatData$State;
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    return-object v0
.end method

.method public getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    .line 466
    const/16 v0, 0x1f

    .line 467
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 468
    .local v1, "result":I
    mul-int v2, v0, v1

    iget-object v3, p0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 469
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int v1, v0, v2

    iget v3, p0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    add-int/2addr v1, v3

    .line 470
    .end local v2    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public isChatbotRole()Z
    .locals 1

    .line 323
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsChatbotRole:Z

    return v0
.end method

.method public isGroupChat()Z
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    return v0
.end method

.method public isIconUpdatedRequiredOnSessionEstablished()Z
    .locals 1

    .line 311
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsIconUpdateRequiredOnSessionEstablished:Z

    return v0
.end method

.method public isMuted()Z
    .locals 1

    .line 315
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsMuted:Z

    return v0
.end method

.method public isReusable()Z
    .locals 1

    .line 319
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    return v0
.end method

.method public setContributionId(Ljava/lang/String;)V
    .locals 0
    .param p1, "contributionId"    # Ljava/lang/String;

    .line 257
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mContributionId:Ljava/lang/String;

    .line 258
    return-void
.end method

.method public setConversationId(Ljava/lang/String;)V
    .locals 0
    .param p1, "conversationId"    # Ljava/lang/String;

    .line 261
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mConversationId:Ljava/lang/String;

    .line 262
    return-void
.end method

.method public setDirection(Lcom/sec/internal/ims/im/ImDirection;)V
    .locals 1
    .param p1, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 280
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    if-eq p1, v0, :cond_0

    .line 281
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    .line 282
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 284
    :cond_0
    return-void
.end method

.method public setIconUpdatedRequiredOnSessionEstablished(Z)V
    .locals 0
    .param p1, "iconUpdateRequired"    # Z

    .line 307
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsIconUpdateRequiredOnSessionEstablished:Z

    .line 308
    return-void
.end method

.method public setId(I)V
    .locals 0
    .param p1, "id"    # I

    .line 202
    iput p1, p0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    .line 203
    return-void
.end method

.method public setOwnIMSI(Ljava/lang/String;)V
    .locals 1
    .param p1, "ownIMSI"    # Ljava/lang/String;

    .line 273
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 274
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    .line 275
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 277
    :cond_0
    return-void
.end method

.method public setOwnPhoneNum(Ljava/lang/String;)V
    .locals 0
    .param p1, "ownNumber"    # Ljava/lang/String;

    .line 269
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnNumber:Ljava/lang/String;

    .line 270
    return-void
.end method

.method public setSessionUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 265
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 266
    return-void
.end method

.method public setSubject(Ljava/lang/String;)V
    .locals 0
    .param p1, "subject"    # Ljava/lang/String;

    .line 253
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    .line 254
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ChatData [mId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ChatData;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mOwnNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnNumber:Ljava/lang/String;

    .line 448
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSubject="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    .line 451
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsMuted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsMuted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMaxParticipantCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ChatData;->mMaxParticipantCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mConversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mConversationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsReusable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mInsertedTimeStamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/im/ChatData;->mInsertedTimeStamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mOwnIMSI="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnIMSI:Ljava/lang/String;

    .line 459
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsChatbotRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsChatbotRole:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 446
    return-object v0
.end method

.method public triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 0
    .param p1, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 436
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->setChanged()V

    .line 437
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ChatData;->notifyObservers(Ljava/lang/Object;)V

    .line 438
    return-void
.end method

.method public updateChatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)V
    .locals 1
    .param p1, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 191
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq v0, p1, :cond_0

    .line 192
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mChatType:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 193
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 195
    :cond_0
    return-void
.end method

.method public updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 1
    .param p1, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 408
    if-eqz p1, :cond_0

    .line 409
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    .line 410
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 412
    :cond_0
    return-void
.end method

.method public updateIsChatbotRole(Z)V
    .locals 1
    .param p1, "isChatbotRole"    # Z

    .line 429
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsChatbotRole:Z

    if-eq p1, v0, :cond_0

    .line 430
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsChatbotRole:Z

    .line 431
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 433
    :cond_0
    return-void
.end method

.method public updateIsMuted(Z)V
    .locals 1
    .param p1, "value"    # Z

    .line 242
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsMuted:Z

    if-eq v0, p1, :cond_0

    .line 243
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsMuted:Z

    .line 244
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 246
    :cond_0
    return-void
.end method

.method public updateIsReusable(Z)V
    .locals 1
    .param p1, "isReusable"    # Z

    .line 422
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    if-eq p1, v0, :cond_0

    .line 423
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ChatData;->mIsReusable:Z

    .line 424
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 426
    :cond_0
    return-void
.end method

.method public updateOwnGroupAlias(Ljava/lang/String;)V
    .locals 1
    .param p1, "alias"    # Ljava/lang/String;

    .line 415
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnGroupAlias:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 416
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mOwnGroupAlias:Ljava/lang/String;

    .line 417
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 419
    :cond_0
    return-void
.end method

.method public updateState(Lcom/sec/internal/ims/im/ChatData$State;)V
    .locals 1
    .param p1, "state"    # Lcom/sec/internal/ims/im/ChatData$State;

    .line 387
    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    if-eq p1, v0, :cond_0

    .line 388
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mState:Lcom/sec/internal/ims/im/ChatData$State;

    .line 389
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 391
    :cond_0
    return-void
.end method

.method public updateSubject(Ljava/lang/String;)V
    .locals 1
    .param p1, "subject"    # Ljava/lang/String;

    .line 394
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 395
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mSubject:Ljava/lang/String;

    .line 396
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 398
    :cond_0
    return-void
.end method

.method public updateSubjectData(Lcom/sec/internal/ims/im/ImSubjectData;)V
    .locals 1
    .param p1, "subjectData"    # Lcom/sec/internal/ims/im/ImSubjectData;

    .line 401
    if-eqz p1, :cond_0

    .line 402
    iput-object p1, p0, Lcom/sec/internal/ims/im/ChatData;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    .line 403
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 405
    :cond_0
    return-void
.end method
