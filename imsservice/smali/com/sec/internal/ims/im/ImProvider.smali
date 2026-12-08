.class public Lcom/sec/internal/ims/im/ImProvider;
.super Landroid/content/ContentProvider;
.source "ImProvider.java"


# static fields
.field private static final AUTO_ACCEPT_FT:[Ljava/lang/String;

.field private static final BOT_USER_AGENT_SETTING:[Ljava/lang/String;

.field private static final CHAT_COLUMNS:[Ljava/lang/String;

.field private static final FILE_TRANSFER_COLUMNS:[Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MESSAGES_COLUMNS:[Ljava/lang/String;

.field private static final MESSAGE_COLUMNS:[Ljava/lang/String;

.field private static final MESSAGE_NOTIFICATIONS_COLUMNS:[Ljava/lang/String;

.field private static final PARTICIPANT_COLUMNS:[Ljava/lang/String;

.field private static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.rcs.im"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private final mCache:Lcom/sec/internal/ims/im/ImCache;


# direct methods
.method static constructor <clinit>()V
    .locals 31

    .line 44
    const-class v0, Lcom/sec/internal/ims/im/ImProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    .line 46
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.rcs.im"

    const-string v2, "messages/*"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 55
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "message/#"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "messagescount/*"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 59
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "chats"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 61
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "enrichedchats"

    const/16 v3, 0xd

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 63
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "chat/*"

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 65
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "participants/*"

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 67
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "unreadmessages/*"

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 69
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const/4 v2, 0x7

    const-string/jumbo v3, "unreadmessagescount"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 71
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 72
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 75
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "unreadmessagescount/*"

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 78
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "filetransfers/*"

    const/16 v3, 0x9

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 80
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "filetransfer/#"

    const/16 v3, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 82
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "messageswithft/*"

    const/16 v3, 0xb

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 84
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "autoacceptft"

    const/16 v3, 0xc

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 86
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "messageswithftcount/*"

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 89
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "settings"

    const/16 v3, 0xe

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 92
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "messagenotifications/*"

    const/16 v3, 0xf

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 96
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "chatidsbycontenttype/*"

    const/16 v3, 0x11

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 99
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "session"

    const/16 v3, 0x12

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 101
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "message"

    const/16 v3, 0x13

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 103
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "participant"

    const/16 v3, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 106
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "clouddeletemessage/#"

    const/16 v3, 0x17

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 108
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "clouddeleteparticipant/#"

    const/16 v3, 0x1a

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 110
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudinsertmessage"

    const/16 v3, 0x15

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 111
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudinsertparticipant"

    const/16 v3, 0x18

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudupdatemessage/#"

    const/16 v3, 0x16

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 115
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudupdateparticipant/#"

    const/16 v3, 0x19

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 117
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudquerymessagerowid/#"

    const/16 v3, 0x1b

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 119
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudquerymessagechatid/*"

    const/16 v3, 0x1c

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 121
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudquerymessageimdnid/*"

    const/16 v3, 0x26

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 123
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudqueryparticipant/*"

    const/16 v3, 0x1d

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 125
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudquerysessionid/#"

    const/16 v3, 0x20

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 127
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudquerysessionchatid/*"

    const/16 v3, 0x1f

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 129
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudinsertsession"

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 130
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudinsertnotification"

    const/16 v3, 0x27

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 131
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudupdatenotification/*"

    const/16 v3, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 132
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "cloudupdatesession/*"

    const/16 v3, 0x24

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 133
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "getreliableimage/*"

    const/16 v3, 0x23

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 134
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "botsetting"

    const/16 v3, 0x25

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 139
    const-string v4, "_id"

    const-string v5, "chat_id"

    const-string/jumbo v6, "sim_imsi"

    const-string v7, "is_group_chat"

    const-string v8, "is_ft_group_chat"

    const-string/jumbo v9, "status"

    const-string/jumbo v10, "subject"

    const-string v11, "is_muted"

    const-string v12, "max_participants_count"

    const-string v13, "imdn_notifications_availability"

    const-string/jumbo v14, "preferred_uri"

    const-string/jumbo v15, "own_sim_imsi"

    const-string v16, "is_chatbot_role"

    filled-new-array/range {v4 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->CHAT_COLUMNS:[Ljava/lang/String;

    .line 155
    const-string v1, "_id"

    const-string v2, "chat_id"

    const-string/jumbo v3, "remote_uri"

    const-string/jumbo v4, "sender_alias"

    const-string v5, "body"

    const-string v6, "notification_disposition_mask"

    const-string v7, "notification_status"

    const-string v8, "inserted_timestamp"

    const-string/jumbo v9, "sent_timestamp"

    const-string v10, "delivered_timestamp"

    const-string v11, "displayed_timestamp"

    const-string v12, "message_type"

    const-string/jumbo v13, "status"

    const-string v14, "direction"

    const-string v15, "content_type"

    const-string v16, "not_displayed_counter"

    const-string v17, "imdn_message_id"

    const-string v18, "maap_traffic_type"

    const-string v19, "messaging_tech"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->MESSAGES_COLUMNS:[Ljava/lang/String;

    .line 177
    const-string v1, "_id"

    const-string v2, "is_filetransfer"

    const-string v3, "direction"

    const-string v4, "chat_id"

    const-string/jumbo v5, "remote_uri"

    const-string/jumbo v6, "sender_alias"

    const-string v7, "content_type"

    const-string v8, "inserted_timestamp"

    const-string v9, "body"

    const-string v10, "notification_disposition_mask"

    const-string v11, "notification_status"

    const-string/jumbo v12, "sent_timestamp"

    const-string v13, "delivered_timestamp"

    const-string v14, "displayed_timestamp"

    const-string v15, "message_type"

    const-string/jumbo v16, "status"

    const-string v17, "not_displayed_counter"

    const-string v18, "imdn_message_id"

    const-string v19, "maap_traffic_type"

    const-string v20, "messaging_tech"

    const-string/jumbo v21, "sim_imsi"

    const-string v22, "file_path"

    const-string v23, "file_size"

    const-string/jumbo v24, "state"

    const-string/jumbo v25, "reason"

    const-string v26, "bytes_transf"

    const-string v27, "ft_status"

    const-string/jumbo v28, "thumbnail_path"

    const-string v29, "is_resumable"

    const-string v30, "ext_info"

    filled-new-array/range {v1 .. v30}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->MESSAGE_COLUMNS:[Ljava/lang/String;

    .line 216
    const-string v1, "_id"

    const-string v2, "chat_id"

    const-string/jumbo v3, "remote_uri"

    const-string/jumbo v4, "sender_alias"

    const-string v5, "file_path"

    const-string v6, "file_size"

    const-string/jumbo v7, "state"

    const-string/jumbo v8, "reason"

    const-string v9, "direction"

    const-string v10, "message_type AS type"

    const-string v11, "inserted_timestamp"

    const-string v12, "bytes_transf"

    const-string v13, "content_type"

    const-string v14, "ft_status"

    const-string/jumbo v15, "thumbnail_path"

    const-string v16, "is_resumable"

    const-string v17, "delivered_timestamp"

    const-string v18, "file_disposition"

    const-string/jumbo v19, "playing_length"

    const-string v20, "ext_info"

    const-string v21, "imdn_message_id"

    const-string/jumbo v22, "sent_timestamp"

    const-string v23, "messaging_tech"

    const-string/jumbo v24, "sim_imsi"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->FILE_TRANSFER_COLUMNS:[Ljava/lang/String;

    .line 244
    const-string v1, "_id"

    const-string v2, "chat_id"

    const-string/jumbo v3, "status"

    const-string/jumbo v4, "type"

    const-string/jumbo v5, "uri"

    const-string v6, "alias"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->PARTICIPANT_COLUMNS:[Ljava/lang/String;

    .line 253
    const-string v0, "id"

    const-string v1, "imdn_id"

    const-string/jumbo v2, "sender_uri"

    const-string/jumbo v3, "status"

    const-string/jumbo v4, "timestamp"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->MESSAGE_NOTIFICATIONS_COLUMNS:[Ljava/lang/String;

    .line 261
    const-string v0, "_id"

    const-string/jumbo v1, "setting_value"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->AUTO_ACCEPT_FT:[Ljava/lang/String;

    .line 266
    const-string v0, "bot_user_agent"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImProvider;->BOT_USER_AGENT_SETTING:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 137
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    return-void
.end method

.method private buildAutoAcceptFtCursor()Landroid/database/Cursor;
    .locals 8

    .line 764
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 765
    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 764
    const-string v2, "ftautaccept"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readLongParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 767
    .local v2, "value":J
    invoke-static {}, Lcom/sec/internal/ims/im/ImUserPreference;->getInstance()Lcom/sec/internal/ims/im/ImUserPreference;

    move-result-object v0

    .line 768
    .local v0, "pref":Lcom/sec/internal/ims/im/ImUserPreference;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImUserPreference;->getFtAutAccept(Landroid/content/Context;)I

    move-result v4

    .line 769
    .local v4, "accept":I
    if-ltz v4, :cond_0

    .line 770
    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "buildAutoAcceptFtCursor: override with user setting - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    int-to-long v2, v4

    .line 774
    :cond_0
    new-instance v5, Landroid/database/MatrixCursor;

    sget-object v6, Lcom/sec/internal/ims/im/ImProvider;->AUTO_ACCEPT_FT:[Ljava/lang/String;

    invoke-direct {v5, v6}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 775
    .local v5, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {v5}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 776
    invoke-virtual {v6, v1}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v1

    .line 777
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 779
    return-object v5
.end method

.method private buildBotUserAgentCursor()Landroid/database/Cursor;
    .locals 9

    .line 788
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_MODEL:Ljava/lang/String;

    .line 789
    .local v0, "model":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    .line 791
    .local v1, "version":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 792
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 793
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "getUserAgent: SimManager is null, return"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    return-object v3

    .line 797
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v5

    const-string/jumbo v6, "rcs_client_version"

    const-string v7, "6.0"

    invoke-static {v4, v5, v6, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 800
    .local v4, "clientVersion":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 801
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOBILE:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x3

    if-nez v6, :cond_3

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOBILE_CZ:Lcom/sec/internal/ims/util/Mno;

    .line 802
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 806
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v7, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v7

    .line 807
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    .line 806
    invoke-virtual {v1, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 807
    :cond_2
    move-object v6, v1

    :goto_0
    move-object v1, v6

    goto :goto_3

    .line 803
    :cond_3
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0x8

    if-le v6, v8, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v8

    .line 804
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    .line 803
    invoke-virtual {v1, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 804
    :cond_4
    move-object v6, v1

    :goto_2
    move-object v1, v6

    .line 810
    :goto_3
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 811
    new-array v3, v7, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v3, v6

    const/4 v6, 0x1

    aput-object v1, v3, v6

    const/4 v6, 0x2

    aput-object v4, v3, v6

    const-string v6, "IM-client/OMA1.0 Samsung/%s-%s Samsung-RCS/%s"

    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 812
    .local v3, "useragent":Ljava/lang/String;
    new-instance v6, Landroid/database/MatrixCursor;

    sget-object v7, Lcom/sec/internal/ims/im/ImProvider;->BOT_USER_AGENT_SETTING:[Ljava/lang/String;

    invoke-direct {v6, v7}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 813
    .local v6, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {v6}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v7

    .line 814
    invoke-virtual {v7, v3}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 815
    return-object v6

    .line 817
    .end local v3    # "useragent":Ljava/lang/String;
    .end local v6    # "cursor":Landroid/database/MatrixCursor;
    :cond_5
    return-object v3
.end method

.method private buildChatCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;

    .line 488
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->CHAT_COLUMNS:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 490
    .local v0, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 491
    .local v1, "chatId":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 492
    return-object v0

    .line 495
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    monitor-enter v2

    .line 496
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v3

    .line 497
    .local v3, "chat":Lcom/sec/internal/ims/im/ImSession;
    if-nez v3, :cond_1

    .line 498
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "buildChatCursor: Session not found "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    monitor-exit v2

    return-object v0

    .line 502
    :cond_1
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 503
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getId()I

    move-result v5

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 504
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 505
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 506
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x1

    if-eqz v5, :cond_2

    move-wide v10, v8

    goto :goto_0

    :cond_2
    move-wide v10, v6

    :goto_0
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 507
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 508
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatStateId()I

    move-result v5

    int-to-long v10, v5

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 509
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 510
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isMuted()Z

    move-result v5

    if-eqz v5, :cond_3

    move-wide v10, v8

    goto :goto_1

    :cond_3
    move-wide v10, v6

    :goto_1
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 511
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getMaxParticipantsCount()I

    move-result v5

    int-to-long v10, v5

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 512
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 513
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 514
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getOwnPhoneNum()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v4

    .line 515
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isChatbotRole()Z

    move-result v5

    if-eqz v5, :cond_4

    move-wide v6, v8

    :cond_4
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 516
    nop

    .end local v3    # "chat":Lcom/sec/internal/ims/im/ImSession;
    monitor-exit v2

    .line 517
    return-object v0

    .line 516
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method private buildFileTransferCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;

    .line 460
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 461
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 462
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildFileTransferCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    return-object v1

    .line 467
    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    nop

    .line 472
    const-string v2, "_id= ?"

    .line 473
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 476
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->FILE_TRANSFER_COLUMNS:[Ljava/lang/String;

    invoke-virtual {v4, v5, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 478
    .local v4, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-nez v5, :cond_1

    .line 479
    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v6, "buildFileTransferCursor: Message not found."

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 481
    return-object v1

    .line 484
    :cond_1
    return-object v4

    .line 468
    .end local v2    # "selection":Ljava/lang/String;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    .end local v4    # "cursorDb":Landroid/database/Cursor;
    :catch_0
    move-exception v2

    .line 469
    .local v2, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v4, "buildFileTransferCursor: Invalid ID"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    return-object v1
.end method

.method private buildIMFTCursorForBufferDBChatId(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 541
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildIMFTCursorForBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 543
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 544
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    return-object v1

    .line 548
    :cond_0
    const-string v2, "chat_id= ? "

    .line 549
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 550
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v4, v1, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 552
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 553
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    :cond_1
    return-object v1
.end method

.method private buildIMFTCursorForBufferDBImdnId(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 579
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildIMFTCursorForBufferDBImdnId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 581
    .local v0, "imdnIdString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 582
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    return-object v1

    .line 586
    :cond_0
    const-string v2, "imdn_message_id=? "

    .line 587
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 588
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v4, v1, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 590
    .local v1, "cursorDb":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 591
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    :cond_1
    return-object v1
.end method

.method private buildIMFTCursorForBufferDBRowId(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 560
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildIMFTCursorForBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 561
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 562
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 563
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    return-object v1

    .line 567
    :cond_0
    const-string v2, "_id= ? "

    .line 568
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 569
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v4, v1, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 571
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 572
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 575
    :cond_1
    return-object v1
.end method

.method private buildMessageNotificationsCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;

    .line 718
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->MESSAGE_NOTIFICATIONS_COLUMNS:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 720
    .local v0, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 721
    .local v1, "imdnString":Ljava/lang/String;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 722
    sget-object v3, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v4, "buildMessageNotificationsCursor: No last segment."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->close()V

    .line 724
    return-object v2

    .line 727
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "imdn_id : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    const-string v3, "imdn_id= ? "

    .line 730
    .local v3, "selection":Ljava/lang/String;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    .line 733
    .local v4, "selectionArgs":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v5, v2, v3, v4, v2}, Lcom/sec/internal/ims/im/ImCache;->queryMessageNotification([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 736
    .local v5, "cursorDb":Landroid/database/Cursor;
    const-string v6, "buildMessageNotificationsCursor: Message not found."

    if-nez v5, :cond_2

    .line 737
    :try_start_0
    sget-object v7, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 739
    nop

    .line 759
    if-eqz v5, :cond_1

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 739
    :cond_1
    return-object v2

    .line 742
    :cond_2
    :try_start_1
    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-nez v2, :cond_3

    .line 743
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 744
    nop

    .line 759
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 744
    return-object v0

    .line 746
    :cond_3
    :goto_0
    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 747
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v2

    const-string v6, "id"

    .line 749
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 748
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v2

    const-string v6, "imdn_id"

    .line 751
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 750
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v2

    const-string/jumbo v6, "sender_uri"

    .line 753
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 752
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v2

    const-string/jumbo v6, "status"

    .line 755
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 754
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v2

    const-string/jumbo v6, "timestamp"

    .line 757
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 756
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 759
    :cond_4
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 760
    .end local v5    # "cursorDb":Landroid/database/Cursor;
    return-object v0

    .line 733
    .restart local v5    # "cursorDb":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "cursor":Landroid/database/MatrixCursor;
    .end local v1    # "imdnString":Ljava/lang/String;
    .end local v3    # "selection":Ljava/lang/String;
    .end local v4    # "selectionArgs":[Ljava/lang/String;
    .end local v5    # "cursorDb":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImProvider;
    .end local p1    # "uri":Landroid/net/Uri;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 759
    .restart local v0    # "cursor":Landroid/database/MatrixCursor;
    .restart local v1    # "imdnString":Ljava/lang/String;
    .restart local v3    # "selection":Ljava/lang/String;
    .restart local v4    # "selectionArgs":[Ljava/lang/String;
    .restart local v5    # "cursorDb":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImProvider;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v6

    if-eqz v5, :cond_5

    :try_start_4
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v7

    invoke-virtual {v2, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v6
.end method

.method private buildMessageOrFtCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 521
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 522
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 523
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-object v1

    .line 528
    :cond_0
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 532
    nop

    .line 533
    const-string v2, "_id= ?"

    .line 534
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 537
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->MESSAGE_COLUMNS:[Ljava/lang/String;

    invoke-virtual {v4, v5, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1

    .line 529
    .end local v2    # "selection":Ljava/lang/String;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 530
    .local v2, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v4, "buildFileTransferCursor: Invalid ID"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    return-object v1
.end method

.method private buildMessagesCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 656
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 657
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 658
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    return-object v1

    .line 662
    :cond_0
    const-string v2, "chat_id= ? "

    .line 663
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 666
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->MESSAGES_COLUMNS:[Ljava/lang/String;

    .line 667
    invoke-virtual {v4, v5, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 669
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 670
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    :cond_1
    return-object v1
.end method

.method private buildParticipantCursor(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;

    .line 677
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->PARTICIPANT_COLUMNS:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 679
    .local v0, "cursor":Landroid/database/MatrixCursor;
    :try_start_0
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 680
    .local v1, "chatId":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 681
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildParticipantCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 682
    return-object v0

    .line 685
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImCache;->getParticipants(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 687
    .local v2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 688
    if-nez v2, :cond_1

    .line 689
    :try_start_1
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildParticipantCursor: Participant not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    monitor-exit v3

    return-object v0

    .line 693
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "buildParticipantCursor: build a cursor for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImParticipant;

    .line 696
    .local v5, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 697
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 698
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 699
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 700
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getType()Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v7

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 701
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v6

    .line 702
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 703
    nop

    .end local v5    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 704
    :cond_2
    monitor-exit v3

    .line 708
    .end local v1    # "chatId":Ljava/lang/String;
    .end local v2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    nop

    .line 709
    return-object v0

    .line 704
    .restart local v1    # "chatId":Ljava/lang/String;
    .restart local v2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :catchall_0
    move-exception v4

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "cursor":Landroid/database/MatrixCursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImProvider;
    .end local p1    # "uri":Landroid/net/Uri;
    :try_start_2
    throw v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 705
    .end local v1    # "chatId":Ljava/lang/String;
    .end local v2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v0    # "cursor":Landroid/database/MatrixCursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImProvider;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catch_0
    move-exception v1

    .line 706
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->close()V

    .line 707
    const/4 v2, 0x0

    return-object v2
.end method

.method private buildParticipantCursorForBufferDB(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 636
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildParticipantCursorForBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 637
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 638
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 639
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildParticipantCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    return-object v1

    .line 643
    :cond_0
    const-string v2, "chat_id= ? "

    .line 644
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 645
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    sget-object v5, Lcom/sec/internal/ims/im/ImProvider;->PARTICIPANT_COLUMNS:[Ljava/lang/String;

    invoke-virtual {v4, v5, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->queryParticipants([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 648
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 649
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildParticipantCursorForBufferDB: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    :cond_1
    return-object v1
.end method

.method private buildSessionCursorForChatId(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 617
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildSessionCursorForchatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 619
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 620
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    return-object v1

    .line 624
    :cond_0
    const-string v2, "chat_id= ? "

    .line 625
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 626
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v4, v1, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 628
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 629
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    :cond_1
    return-object v1
.end method

.method private buildSessionCursorForSessionRowId(Landroid/net/Uri;)Landroid/database/Cursor;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;

    .line 598
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildSessionCursorForSessionRowId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 600
    .local v0, "idString":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 601
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "buildMessageCursor: No last segment."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    return-object v1

    .line 605
    :cond_0
    const-string v2, "_id= ? "

    .line 606
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 607
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v4, v1, v2, v3, v1}, Lcom/sec/internal/ims/im/ImCache;->querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 609
    .local v1, "cursorDb":Landroid/database/Cursor;
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_1

    .line 610
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v5, "buildMessageCursor: Message not found."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    :cond_1
    return-object v1
.end method


# virtual methods
.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "values"    # [Landroid/content/ContentValues;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 331
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bulkInsert "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImCache;->isLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 333
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ImCache is not ready yet."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    return v1

    .line 336
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/16 v2, 0x1e

    if-eq v0, v2, :cond_1

    .line 343
    return v1

    .line 338
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_INSERT_SESSION "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudsearchAndInsertSession(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 272
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImCache;->isLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 275
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ImCache is not ready yet."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return v1

    .line 278
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/16 v2, 0x17

    if-eq v0, v2, :cond_2

    const/16 v2, 0x1a

    if-eq v0, v2, :cond_1

    .line 293
    return v1

    .line 285
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLOUD_DELETE_PARTICIPANT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 287
    .local v0, "id":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->cloudDeleteParticipant(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 280
    .end local v0    # "id":Ljava/lang/String;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLOUD_DELETE_MESSAGE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 282
    .local v0, "idString":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->cloudDeleteMessage(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 298
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 303
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImCache;->isLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 306
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ImCache is not ready yet."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    return-object v1

    .line 310
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/16 v2, 0x15

    if-eq v0, v2, :cond_3

    const/16 v2, 0x18

    if-eq v0, v2, :cond_2

    const/16 v2, 0x27

    if-eq v0, v2, :cond_1

    .line 326
    return-object v1

    .line 320
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_INSERT_NOTIFICATION "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudInsertNotification(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 316
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLOUD_INSERT_PARTICIPANT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudInsertParticipant(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 312
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLOUD_INSERT_MESSAGE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudInsertMessage(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 348
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "mode"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 823
    const/4 v0, 0x0

    .line 824
    .local v0, "pfd":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    .line 827
    .local v1, "location":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x23

    if-eq v2, v4, :cond_0

    .line 846
    return-object v3

    .line 829
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ge v2, v4, :cond_1

    .line 831
    return-object v3

    .line 833
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/rcsreliable_d/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 834
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 835
    .local v2, "fileLocation":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 837
    .local v3, "reliableImage":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 838
    const/high16 v4, 0x10000000

    invoke-static {v3, v4}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 840
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/io/File;->setLastModified(J)Z

    .line 841
    sget-object v4, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "get RELIABLE_IMAGE "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 843
    :cond_2
    return-object v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 354
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImCache;->isLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 356
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    .line 355
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 361
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    if-eqz v0, :cond_b

    const/4 v2, 0x1

    if-eq v0, v2, :cond_a

    const/4 v2, 0x4

    if-eq v0, v2, :cond_9

    const/4 v2, 0x5

    if-eq v0, v2, :cond_8

    const/16 v2, 0xa

    if-eq v0, v2, :cond_7

    const/16 v2, 0xc

    if-eq v0, v2, :cond_6

    const/16 v2, 0xf

    if-eq v0, v2, :cond_5

    const/16 v2, 0x1f

    if-eq v0, v2, :cond_4

    const/16 v2, 0x20

    if-eq v0, v2, :cond_3

    const/16 v2, 0x25

    if-eq v0, v2, :cond_2

    const/16 v2, 0x26

    if-eq v0, v2, :cond_1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 421
    return-object v1

    .line 406
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_PARTICIPANT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildParticipantCursorForBufferDB(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 400
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_MESSAGE_CHATID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildIMFTCursorForBufferDBChatId(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 397
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_MESSAGE_ROWID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildIMFTCursorForBufferDBRowId(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 392
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "all_participant query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/sec/internal/ims/im/ImCache;->queryParticipants([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 388
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "all_message query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 384
    :pswitch_5
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "all_session query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0, p2, p3, p4, p5}, Lcom/sec/internal/ims/im/ImCache;->querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 403
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_MESSAGE_IMDNID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildIMFTCursorForBufferDBImdnId(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 415
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "BOT_SETTING"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImProvider;->buildBotUserAgentCursor()Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 409
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_SESSION_ID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildSessionCursorForSessionRowId(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 412
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BUFFERDB_QUERY_SESSION_CHATID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildSessionCursorForChatId(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 378
    :cond_5
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildMessageNotificationsCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 381
    :cond_6
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImProvider;->buildAutoAcceptFtCursor()Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 375
    :cond_7
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildFileTransferCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 372
    :cond_8
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildParticipantCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 363
    :cond_9
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildChatCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 366
    :cond_a
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildMessageOrFtCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 369
    :cond_b
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImProvider;->buildMessagesCursor(Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 357
    :cond_c
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ImCache is not ready yet or NoSimCard"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    return-object v1

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1b
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public shutdown()V
    .locals 1

    .line 784
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImCache;->closeDB()V

    .line 785
    return-void
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 427
    sget-object v0, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 429
    .local v0, "idString":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImCache;->isLoaded()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 430
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ImCache is not ready yet."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    return v2

    .line 434
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    const/16 v3, 0x16

    if-eq v1, v3, :cond_4

    const/16 v3, 0x19

    if-eq v1, v3, :cond_3

    const/16 v3, 0x24

    if-eq v1, v3, :cond_2

    const/16 v3, 0x28

    if-eq v1, v3, :cond_1

    .line 455
    return v2

    .line 444
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BUFFERDB_UPDATE_NOTIFICATION "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudupdateNotification(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 448
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLOUD_UPDATE_SESSION "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudUpdateSession(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 440
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLOUD_UPDATE_PARTICIPANT "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudUpdateParticipant(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 436
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/ImProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CLOUD_UPDATE_MESSAGE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/im/ImCache;->cloudUpdateMessage(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1
.end method
