.class public Lcom/sec/internal/ims/im/FtTranslation;
.super Ljava/lang/Object;
.source "FtTranslation.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IFtEventListener;


# static fields
.field private static final INNER_RELIABLE_URI:Ljava/lang/String; = "content://com.samsung.rcs.im/getreliableimage/"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mImModule:Lcom/sec/internal/ims/im/ImModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lcom/sec/internal/ims/im/FtTranslation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/im/ImModule;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "imImModule"    # Lcom/sec/internal/ims/im/ImModule;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtTranslation;->mContext:Landroid/content/Context;

    .line 48
    iput-object p2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 51
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 54
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastIntent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isBMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->OWNER:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_0

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 62
    :goto_0
    return-void
.end method

.method private getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I
    .locals 4
    .param p1, "state"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 565
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 566
    return v0

    .line 569
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/FtTranslation$1;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v3, 0x2

    if-eq v1, v3, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    .line 579
    return v0

    .line 577
    :cond_1
    return v2

    .line 575
    :cond_2
    return v3

    .line 573
    :cond_3
    return v2

    .line 571
    :cond_4
    return v0
.end method

.method private handleFileResizeResponse(Landroid/content/Intent;)V
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;

    .line 239
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 240
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 241
    .local v1, "messageId":J
    const-string/jumbo v3, "request_result"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 242
    .local v3, "isSuccessful":Z
    const-string v4, "filePath"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 243
    .local v4, "filePath":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    long-to-int v6, v1

    invoke-virtual {v5, v6, v3, v4}, Lcom/sec/internal/ims/im/ImModule;->handleFileResizeResponse(IZLjava/lang/String;)V

    .line 244
    return-void
.end method

.method private requestAcceptFileTransfer(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 180
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 182
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 183
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 185
    .local v1, "messageId":Ljava/lang/Long;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->acceptFileTransfer(I)V

    .line 187
    .end local v1    # "messageId":Ljava/lang/Long;
    :cond_0
    return-void
.end method

.method private requestAttachFileToGroupChat(Landroid/content/Intent;)V
    .locals 24
    .param p1, "intent"    # Landroid/content/Intent;

    .line 144
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 145
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestAttachFileToGroupChat()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    const-string v1, "chatId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 147
    .local v1, "chatId":Ljava/lang/String;
    const-string v2, "filePath"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 148
    .local v14, "filePath":Ljava/lang/String;
    const/4 v2, 0x0

    const-string v3, "is_resizable"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    .line 149
    .local v15, "isResizable":Z
    const-string v3, "disposition_notification"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 150
    .local v16, "disposition":Ljava/lang/String;
    nop

    .line 151
    const-string/jumbo v3, "request_session_id"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 150
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v17

    .line 152
    .local v17, "requestMessageId":Ljava/lang/String;
    const-string v3, "is_broadcast_msg"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v18

    .line 153
    .local v18, "isBroadcastMsg":Z
    const-string v3, "ismassfiletransfer"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v19

    .line 154
    .local v19, "isExtraFt":Z
    const-string v3, "isftsms"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v20

    .line 155
    .local v20, "isFtSms":Z
    sget-object v2, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    .line 156
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FileDisposition;->toInt()I

    move-result v2

    const-string v3, "file_disposition"

    move-object/from16 v13, p1

    invoke-virtual {v13, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 155
    invoke-static {v2}, Lcom/sec/internal/ims/im/FileDisposition;->valueOf(I)Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v21

    .line 157
    .local v21, "fileDisposition":Lcom/sec/internal/ims/im/FileDisposition;
    const-string v2, "ft_contenttype"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 159
    .local v22, "contentType":Ljava/lang/String;
    move-object/from16 v12, p0

    iget-object v2, v12, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 160
    invoke-static/range {v16 .. v16}, Lcom/sec/internal/ims/im/NotificationStatus;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 159
    const/16 v23, 0x0

    move-object v3, v1

    move-object v4, v14

    move-object/from16 v6, v17

    move-object/from16 v7, v22

    move v8, v15

    move/from16 v9, v18

    move/from16 v10, v19

    move/from16 v11, v20

    move-object/from16 v12, v23

    move-object/from16 v13, v21

    invoke-virtual/range {v2 .. v13}, Lcom/sec/internal/ims/im/ImModule;->attachFileToGroupChat(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    .line 162
    return-void
.end method

.method private requestAttachFileToSingleChat(Landroid/content/Intent;)V
    .locals 28
    .param p1, "intent"    # Landroid/content/Intent;

    .line 98
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 99
    .local v1, "extras":Landroid/os/Bundle;
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestAttachFileToSingleChat()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    const-string v0, "filePath"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 101
    .local v15, "filePath":Ljava/lang/String;
    const-string v0, "contactUri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/net/Uri;

    .line 102
    .local v16, "uri":Landroid/net/Uri;
    const/4 v0, 0x0

    const-string v2, "is_resizable"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v17

    .line 103
    .local v17, "isResizable":Z
    const-string/jumbo v2, "preferred_line"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 104
    .local v18, "preferredLine":Ljava/lang/String;
    const-string v2, "disposition_notification"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 105
    .local v14, "disposition":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    .line 106
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FileDisposition;->toInt()I

    move-result v2

    const-string v3, "file_disposition"

    move-object/from16 v13, p1

    invoke-virtual {v13, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 105
    invoke-static {v2}, Lcom/sec/internal/ims/im/FileDisposition;->valueOf(I)Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v19

    .line 107
    .local v19, "fileDisposition":Lcom/sec/internal/ims/im/FileDisposition;
    nop

    .line 108
    const-string/jumbo v2, "request_session_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 107
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    .line 109
    .local v12, "requestMessageId":Ljava/lang/String;
    const-string v2, "is_publicAccountMsg"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v20

    .line 111
    .local v20, "isPublicAccountMsg":Z
    const-string v2, "ismassfiletransfer"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v21

    .line 112
    .local v21, "isExtraFt":Z
    const-string v2, "isftsms"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v22

    .line 113
    .local v22, "isFtSms":Z
    const-string/jumbo v0, "sim_slot_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 114
    .local v11, "slotId":Ljava/lang/String;
    const-string v0, "ft_contenttype"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 116
    .local v23, "contentType":Ljava/lang/String;
    const/4 v2, 0x0

    .line 117
    .local v2, "phoneId":I
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 119
    :try_start_0
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    .end local v2    # "phoneId":I
    .local v0, "phoneId":I
    goto :goto_0

    .line 120
    .end local v0    # "phoneId":I
    .restart local v2    # "phoneId":I
    :catch_0
    move-exception v0

    .line 121
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid slot id : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    move v0, v2

    .end local v2    # "phoneId":I
    .local v0, "phoneId":I
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "phoneId= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    if-eqz v20, :cond_1

    .line 126
    const-string/jumbo v2, "publicAccount_Send_Domain"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 127
    .local v2, "publicAccountDomain":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/internal/ims/util/PublicAccountUri;->setPublicAccountDomain(Ljava/lang/String;)V

    .line 130
    .end local v2    # "publicAccountDomain":Ljava/lang/String;
    :cond_1
    if-eqz v15, :cond_2

    if-eqz v16, :cond_2

    if-eqz v12, :cond_2

    .line 131
    move-object/from16 v10, p0

    iget-object v2, v10, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual/range {v16 .. v16}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 132
    invoke-static {v14}, Lcom/sec/internal/ims/im/NotificationStatus;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    const/16 v24, 0x0

    .line 131
    move v3, v0

    move-object v4, v15

    move-object v7, v12

    move-object/from16 v8, v23

    move/from16 v9, v20

    move/from16 v10, v17

    move-object/from16 v25, v11

    .end local v11    # "slotId":Ljava/lang/String;
    .local v25, "slotId":Ljava/lang/String;
    move-object/from16 v11, v18

    move-object/from16 v26, v12

    .end local v12    # "requestMessageId":Ljava/lang/String;
    .local v26, "requestMessageId":Ljava/lang/String;
    move/from16 v12, v21

    move/from16 v13, v22

    move-object/from16 v27, v1

    move-object v1, v14

    .end local v14    # "disposition":Ljava/lang/String;
    .local v1, "disposition":Ljava/lang/String;
    .local v27, "extras":Landroid/os/Bundle;
    move-object/from16 v14, v24

    move-object/from16 v24, v1

    move-object v1, v15

    .end local v15    # "filePath":Ljava/lang/String;
    .local v1, "filePath":Ljava/lang/String;
    .local v24, "disposition":Ljava/lang/String;
    move-object/from16 v15, v19

    invoke-virtual/range {v2 .. v15}, Lcom/sec/internal/ims/im/ImModule;->attachFileToSingleChat(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ZZLjava/lang/String;Lcom/sec/internal/ims/im/FileDisposition;)Ljava/util/concurrent/Future;

    move-object/from16 v4, v24

    move-object/from16 v5, v26

    goto :goto_1

    .line 130
    .end local v24    # "disposition":Ljava/lang/String;
    .end local v25    # "slotId":Ljava/lang/String;
    .end local v26    # "requestMessageId":Ljava/lang/String;
    .end local v27    # "extras":Landroid/os/Bundle;
    .local v1, "extras":Landroid/os/Bundle;
    .restart local v11    # "slotId":Ljava/lang/String;
    .restart local v12    # "requestMessageId":Ljava/lang/String;
    .restart local v14    # "disposition":Ljava/lang/String;
    .restart local v15    # "filePath":Ljava/lang/String;
    :cond_2
    move-object/from16 v27, v1

    move-object/from16 v25, v11

    move-object/from16 v26, v12

    move-object/from16 v24, v14

    move-object v1, v15

    .line 136
    .end local v11    # "slotId":Ljava/lang/String;
    .end local v12    # "requestMessageId":Ljava/lang/String;
    .end local v14    # "disposition":Ljava/lang/String;
    .end local v15    # "filePath":Ljava/lang/String;
    .local v1, "filePath":Ljava/lang/String;
    .restart local v24    # "disposition":Ljava/lang/String;
    .restart local v25    # "slotId":Ljava/lang/String;
    .restart local v26    # "requestMessageId":Ljava/lang/String;
    .restart local v27    # "extras":Landroid/os/Bundle;
    sget-object v2, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "illegal arguments from message app: filePath: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "uri: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-static/range {v16 .. v16}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "disposition: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, v24

    .end local v24    # "disposition":Ljava/lang/String;
    .local v4, "disposition":Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "requestMessageId: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v26

    .end local v26    # "requestMessageId":Ljava/lang/String;
    .local v5, "requestMessageId":Ljava/lang/String;
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 136
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    :goto_1
    return-void
.end method

.method private requestCancelFileTransfer(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 222
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 224
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 225
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 227
    .local v1, "messageId":Ljava/lang/Long;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->cancelFileTransfer(I)V

    .line 229
    .end local v1    # "messageId":Ljava/lang/Long;
    :cond_0
    return-void
.end method

.method private requestDeclineFileTransfer(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 190
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 192
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 193
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 195
    .local v1, "messageId":Ljava/lang/Long;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->rejectFileTransfer(I)V

    .line 197
    .end local v1    # "messageId":Ljava/lang/Long;
    :cond_0
    return-void
.end method

.method private requestReadFile(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 173
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 175
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 176
    .local v1, "messageId":Ljava/lang/Long;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImModule;->readFile(J)V

    .line 177
    return-void
.end method

.method private requestResumeReceivingFileTransfer(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 212
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 214
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 215
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 217
    .local v1, "messageId":Ljava/lang/Long;
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->resumeReceivingTransfer(I)V

    .line 219
    .end local v1    # "messageId":Ljava/lang/Long;
    :cond_0
    return-void
.end method

.method private requestResumeSendingFileTransfer(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 200
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 202
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 203
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 204
    .local v1, "messageId":Ljava/lang/Long;
    const/4 v2, 0x0

    const-string v3, "is_resizable"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 205
    .local v2, "isResizable":Z
    sget-object v3, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestResumeSendingFileTransfer isResizable="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v4

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/im/ImModule;->resumeSendingTransfer(IZ)V

    .line 209
    .end local v1    # "messageId":Ljava/lang/Long;
    .end local v2    # "isResizable":Z
    :cond_0
    return-void
.end method

.method private requestSendFile(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 165
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 167
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 168
    .local v1, "messageId":Ljava/lang/Long;
    const-string v2, "device_name"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 169
    .local v2, "deviceName":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5, v2}, Lcom/sec/internal/ims/im/ImModule;->sendFile(JLjava/lang/String;)V

    .line 170
    return-void
.end method

.method private requestSetAutoAcceptFt(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 232
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 234
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "autoAcceptState"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 235
    .local v1, "accept":I
    iget-object v2, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->setAutoAcceptFt(I)V

    .line 236
    return-void
.end method


# virtual methods
.method public handleIntent(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 66
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 67
    .local v0, "action":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Received intent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.ATTACH_FILE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestAttachFileToSingleChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 70
    :cond_0
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.ATTACH_FILE_TO_GROUP_CHAT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 71
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestAttachFileToGroupChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 72
    :cond_1
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.TRANSFER_ACCEPT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 73
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestAcceptFileTransfer(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 74
    :cond_2
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.TRANSFER_CANCEL"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 75
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestCancelFileTransfer(Landroid/content/Intent;)V

    goto :goto_0

    .line 76
    :cond_3
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.TRANSFER_DECLINE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 77
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestDeclineFileTransfer(Landroid/content/Intent;)V

    goto :goto_0

    .line 78
    :cond_4
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.RESUME_SENDING_FILE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 79
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestResumeSendingFileTransfer(Landroid/content/Intent;)V

    goto :goto_0

    .line 80
    :cond_5
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.RESUME_INCOMING_FILE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 81
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestResumeReceivingFileTransfer(Landroid/content/Intent;)V

    goto :goto_0

    .line 82
    :cond_6
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.SEND_FILE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 83
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestSendFile(Landroid/content/Intent;)V

    goto :goto_0

    .line 84
    :cond_7
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.READ_FILE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 85
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestReadFile(Landroid/content/Intent;)V

    goto :goto_0

    .line 86
    :cond_8
    nop

    .line 87
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.SEND_FILE_TO_GROUP_CHAT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 88
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestSendFile(Landroid/content/Intent;)V

    goto :goto_0

    .line 89
    :cond_9
    const-string v1, "com.samsung.rcs.framework.filetransfer.action.SET_AUTO_ACCEPT_FT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 90
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->requestSetAutoAcceptFt(Landroid/content/Intent;)V

    goto :goto_0

    .line 91
    :cond_a
    const-string v1, "com.samsung.rcs.framework.filetransfer.response.RESPONSE_FILE_RESIZE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 93
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtTranslation;->handleFileResizeResponse(Landroid/content/Intent;)V

    .line 95
    :cond_b
    :goto_0
    return-void
.end method

.method public onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 509
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCancelRequestFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 512
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 513
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.REQUEST_FAILED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 515
    const-string v1, "invokingAction"

    const-string v2, "com.samsung.rcs.framework.filetransfer.action.TRANSFER_CANCEL"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 518
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 519
    return-void
.end method

.method public onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "resizeLimit"    # J

    .line 491
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestLargeMessageModeFileResize()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    const-string v0, "msg is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 495
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 496
    const-string v1, "com.samsung.rcs.framework.filetransfer.request.REQUEST_FILE_RESIZE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 497
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 498
    nop

    .line 499
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 498
    :goto_0
    const-string/jumbo v3, "request_session_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 500
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 501
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "filePath"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 502
    const-string/jumbo v1, "resize_limit"

    invoke-virtual {v0, v1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 504
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 505
    return-void
.end method

.method public onFileTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 266
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onFileTransferAttached()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    const-string v0, "msg is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 270
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_ATTACHED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 272
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 273
    nop

    .line 274
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 273
    :goto_0
    const-string/jumbo v3, "request_session_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 275
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 276
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 277
    nop

    .line 278
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    .line 277
    const-string v2, "bytesTotal"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 279
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferMech()I

    move-result v1

    const-string v2, "ft_mech"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 281
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 282
    return-void
.end method

.method public onFileTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 248
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onFileTransferCreated()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    const-string v0, "msg is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 253
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 254
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_CREATED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 255
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 256
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 257
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 258
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "filePath"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    nop

    .line 260
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    .line 259
    const-string v2, "bytesTotal"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 261
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 262
    return-void
.end method

.method public onFileTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 9
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 355
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onFileTransferReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getReliableMessage()Ljava/lang/String;

    move-result-object v0

    .line 359
    .local v0, "reliableMessage":Ljava/lang/String;
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 360
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 361
    const-string v2, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_INCOMING"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 362
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string/jumbo v3, "sessionId"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 363
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "chatId"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fileName"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 365
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    const-string v3, "contactUri"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 366
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v2

    const-string v4, "bytesTotal"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 367
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isAutoAccept()Z

    move-result v2

    const-string v3, "auto_accepted"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 368
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getThumbnailPath()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "thumbnailPath"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 369
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTimeDuration()I

    move-result v2

    const-string/jumbo v3, "timeDuration"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 370
    nop

    .line 371
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 370
    :goto_0
    const-string/jumbo v3, "outgoing_request"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 372
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileExpire()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file_expire"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 373
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getIsSlmSvcMsg()Z

    move-result v2

    const-string v3, "is_standalone"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 374
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v2

    .line 375
    .local v2, "type":I
    const-string v3, "message_type"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 377
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v3

    .line 378
    .local v3, "fileDisposition":Lcom/sec/internal/ims/im/FileDisposition;
    if-nez v3, :cond_1

    .line 379
    sget-object v3, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    .line 381
    :cond_1
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FileDisposition;->toInt()I

    move-result v5

    const-string v6, "file_disposition"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 382
    sget-object v5, Lcom/sec/internal/ims/im/FileDisposition;->RENDER:Lcom/sec/internal/ims/im/FileDisposition;

    if-ne v3, v5, :cond_2

    .line 383
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getPlayingLength()I

    move-result v5

    const-string/jumbo v6, "playing_length"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 386
    :cond_2
    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v5, :cond_3

    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v6, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v5, v6}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 387
    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 388
    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    .line 387
    const-string/jumbo v6, "preferred_line"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 390
    :cond_3
    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mDeviceName:Ljava/lang/String;

    if-eqz v5, :cond_4

    .line 391
    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mDeviceName:Ljava/lang/String;

    const-string v6, "device_name"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 393
    :cond_4
    iget-object v5, p1, Lcom/sec/internal/ims/im/FtMessage;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v5

    const-string/jumbo v6, "sessionDirection"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 395
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isRoutingMsg()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 396
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isRoutingMsg()Z

    move-result v5

    const-string v6, "is_routingMsg"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 397
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    if-eq v5, v6, :cond_5

    .line 398
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->getId()I

    move-result v5

    const-string/jumbo v6, "routing_msg_type"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 402
    :cond_5
    if-eqz v0, :cond_6

    .line 403
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "content://com.samsung.rcs.im/getreliableimage/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    .line 404
    invoke-virtual {v0, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 405
    .local v4, "uri":Ljava/lang/String;
    const-string/jumbo v5, "reliable_message"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 408
    .end local v4    # "uri":Ljava/lang/String;
    :cond_6
    iget-boolean v4, p1, Lcom/sec/internal/ims/im/FtMessage;->mExtraFt:Z

    const-string v5, "ismassfiletransfer"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 410
    instance-of v4, p1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v4, :cond_7

    .line 411
    const/high16 v4, 0x10000000

    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_1

    .line 413
    :cond_7
    iget-boolean v4, p1, Lcom/sec/internal/ims/im/FtMessage;->mIsAutoDownload:Z

    const-string v5, "ft_autodownload"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 416
    :goto_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v4, v5, :cond_9

    .line 417
    nop

    .line 418
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    if-nez v4, :cond_8

    const-string v4, ""

    goto :goto_2

    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 417
    :goto_2
    const-string v5, "from"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 420
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferMech()I

    move-result v4

    const-string v5, "ft_mech"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 422
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getSuggestion()Ljava/lang/String;

    move-result-object v4

    .line 423
    .local v4, "suggestion":Ljava/lang/String;
    if-eqz v4, :cond_a

    .line 425
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 426
    .local v5, "jsonObj":Lorg/json/JSONObject;
    const-string/jumbo v6, "persistent"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 427
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v6

    .line 431
    .end local v5    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_3

    .line 428
    :catch_0
    move-exception v5

    .line 429
    .local v5, "e":Lorg/json/JSONException;
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V

    .line 430
    sget-object v6, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v7, "no suggestions "

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    .end local v5    # "e":Lorg/json/JSONException;
    :goto_3
    sget-object v5, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "suggestion = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    const-string v5, "extra_suggestion_text"

    invoke-virtual {v1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 436
    :cond_a
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v5

    .line 437
    .local v5, "maapTrafficType":Ljava/lang/String;
    if-eqz v5, :cond_b

    .line 438
    sget-object v6, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onFileTransferReceived, maapTrafficType = ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    const-string v6, "maap_traffic_type"

    invoke-virtual {v1, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 442
    :cond_b
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 443
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 476
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onImdnNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_MESSAGE_NOTIFICATION_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 479
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 480
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 481
    nop

    .line 482
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 481
    const-string v2, "message_notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 483
    nop

    .line 484
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 483
    const-string v2, "message_notification_status_received"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 485
    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 486
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 487
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 523
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    const-string v0, "message is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_SEND_MESSAGE_RESPONSE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 527
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 528
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 530
    instance-of v1, p1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v1, :cond_0

    .line 531
    const/4 v1, 0x1

    const-string v2, "is_ft"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 534
    :cond_0
    const/4 v1, 0x0

    const-string/jumbo v2, "response_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 535
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 536
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getErrorReasonForStrategyResponse(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 537
    :cond_1
    move-object v1, v2

    .line 535
    :goto_0
    const-string v3, "error_reason"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 538
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    if-eqz v1, :cond_3

    if-eqz p3, :cond_3

    .line 539
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isDisplayBotError()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 540
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/SipResponse;->getId()I

    move-result v1

    const-string/jumbo v3, "sip_error"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 542
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isDisplayWarnText()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 543
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImError;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "warn_text"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 546
    :cond_3
    nop

    .line 547
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const-wide/16 v3, -0x1

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 546
    :goto_1
    const-string/jumbo v1, "request_message_id"

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 548
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isBroadcastMsg()Z

    move-result v1

    const-string v3, "is_broadcast_msg"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 549
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 550
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "preferred_line"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 552
    :cond_5
    instance-of v1, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v1, :cond_6

    .line 553
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDataUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ftsms_dataurl"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 554
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getFileBrandedUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ftsms_brandedurl"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 556
    :cond_6
    nop

    .line 557
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    .line 556
    :cond_7
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/FtTranslation;->getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I

    move-result v1

    const-string/jumbo v2, "required_action"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 558
    nop

    .line 559
    if-nez p2, :cond_8

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->ordinal()I

    move-result v1

    goto :goto_2

    .line 560
    :cond_8
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getErrorNotificationId()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->ordinal()I

    move-result v1

    .line 558
    :goto_2
    const-string v2, "error_notification_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 561
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 562
    return-void
.end method

.method public onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 448
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTransferCanceled()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 451
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 452
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_CANCELED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 453
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 454
    nop

    .line 455
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 454
    :goto_0
    const-string/jumbo v3, "request_session_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 456
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 457
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    const-string/jumbo v2, "sessionDirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 458
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 459
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message_imdn"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 460
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 461
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImModule;->hasChatbotParticipant(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 462
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    :goto_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/CancelReason;->getId()I

    move-result v1

    .line 460
    const-string/jumbo v2, "reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 463
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getResumableOptionCode()I

    move-result v1

    const-string/jumbo v2, "resumable_option_code"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 464
    iget-object v1, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v2, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 465
    iget-object v1, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 466
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 465
    const-string/jumbo v2, "preferred_line"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 468
    :cond_2
    nop

    .line 469
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getErrorNotificationId()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->ordinal()I

    move-result v1

    .line 468
    const-string v2, "error_notification_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 470
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 471
    return-void
.end method

.method public onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 311
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTransferCompleted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 314
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 315
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 316
    nop

    .line 317
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 316
    :goto_0
    const-string/jumbo v3, "request_session_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 318
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 319
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 320
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    const-string/jumbo v2, "sessionDirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 321
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 322
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message_imdn"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 323
    nop

    .line 324
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    .line 323
    const-string v2, "bytesTotal"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 325
    nop

    .line 326
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDesiredNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    .line 327
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 325
    const-string v2, "notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 328
    nop

    .line 329
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v1, v2, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileExpire()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, ""

    .line 328
    :goto_1
    const-string v2, "file_expire"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 331
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v1

    .line 332
    .local v1, "fileDisposition":Lcom/sec/internal/ims/im/FileDisposition;
    if-nez v1, :cond_2

    .line 333
    sget-object v1, Lcom/sec/internal/ims/im/FileDisposition;->ATTACH:Lcom/sec/internal/ims/im/FileDisposition;

    .line 335
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FileDisposition;->toInt()I

    move-result v2

    const-string v3, "file_disposition"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 336
    sget-object v2, Lcom/sec/internal/ims/im/FileDisposition;->RENDER:Lcom/sec/internal/ims/im/FileDisposition;

    if-ne v1, v2, :cond_3

    .line 337
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getPlayingLength()I

    move-result v2

    const-string/jumbo v3, "playing_length"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 340
    :cond_3
    iget-object v2, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v2, :cond_4

    iget-object v2, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    sget-object v3, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2, v3}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 341
    iget-object v2, p1, Lcom/sec/internal/ims/im/FtMessage;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    .line 342
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 341
    const-string/jumbo v3, "preferred_line"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 345
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDataUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ftsms_dataurl"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 346
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isFtSms()Z

    move-result v2

    const-string v3, "isftsms"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 347
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isFtSms()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 348
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileBrandedUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ftsms_brandedurl"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 350
    :cond_5
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 351
    return-void
.end method

.method public onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 286
    sget-object v0, Lcom/sec/internal/ims/im/FtTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTransferProgressReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 289
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.filetransfer.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 290
    const-string v1, "com.samsung.rcs.framework.filetransfer.notification.TRANSFER_PROGRESS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 292
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chatId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 293
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    const-string/jumbo v2, "sessionDirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 294
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 295
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "message_imdn"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 296
    nop

    .line 297
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    .line 296
    const-string v2, "bytesDone"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 298
    nop

    .line 299
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    .line 298
    const-string v2, "bytesTotal"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 301
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/FtTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 302
    return-void
.end method

.method public onTransferStarted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 307
    return-void
.end method
