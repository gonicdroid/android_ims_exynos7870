.class public Lcom/sec/internal/ims/gls/GlsTranslation;
.super Ljava/lang/Object;
.source "GlsTranslation.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IMessageEventListener;
.implements Lcom/sec/internal/ims/im/IFtEventListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/sec/internal/ims/gls/GlsTranslation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/gls/GlsModule;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "glsModule"    # Lcom/sec/internal/ims/gls/GlsModule;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p2, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 39
    iput-object p1, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mContext:Landroid/content/Context;

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/gls/GlsModule;->registerFtEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IFtEventListener;)V

    .line 41
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/gls/GlsModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 42
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 388
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 389
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;Z)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "isForeground"    # Z

    .line 392
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastIntent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    if-eqz p2, :cond_0

    .line 394
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 397
    return-void
.end method

.method private getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I
    .locals 4
    .param p1, "state"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 495
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation$1;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    .line 505
    return v1

    .line 503
    :cond_0
    return v2

    .line 501
    :cond_1
    return v3

    .line 499
    :cond_2
    return v2

    .line 497
    :cond_3
    return v1
.end method

.method private requestAcceptLocationShare(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 152
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 153
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 154
    .local v1, "sessionId":J
    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->acceptLocationShare(J)V

    .line 155
    return-void
.end method

.method private requestCreateInCallLocationShare(Landroid/content/Intent;)V
    .locals 19
    .param p1, "intent"    # Landroid/content/Intent;

    .line 121
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestCreateInCallLocationShare()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 124
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 125
    .local v1, "chatId":Ljava/lang/String;
    const-string v2, "contactUri"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/net/Uri;

    .line 126
    .local v11, "contactUri":Landroid/net/Uri;
    const/4 v2, 0x0

    .line 127
    .local v2, "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    nop

    .line 128
    const-string v3, "disposition_notification"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 129
    .local v12, "disposition":Ljava/lang/String;
    const-string v3, "location"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Landroid/location/Location;

    .line 130
    .local v13, "location":Landroid/location/Location;
    const-string v3, "label"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 131
    .local v14, "label":Ljava/lang/String;
    nop

    .line 132
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 131
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    .line 133
    .local v15, "requestMessageId":Ljava/lang/String;
    const/4 v3, 0x0

    .line 135
    .local v3, "isGroupChat":Z
    const-string v4, "is_publicAccountMsg"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v16

    .line 138
    .local v16, "isPublicAccountMsg":Z
    nop

    .line 139
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    .line 138
    const-string v5, "com.samsung.rcs.framework.geolocationshare.action.CREATE_SHARE_LOCATION_INCALL"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 140
    invoke-virtual {v11}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    move-object/from16 v17, v2

    move/from16 v18, v3

    goto :goto_0

    .line 141
    :cond_0
    nop

    .line 142
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    .line 141
    const-string v5, "com.samsung.rcs.framework.geolocationshare.action.CREATE_SHARE_LOCATION_INCALL_GC"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 143
    const-string/jumbo v4, "sip:anonymous@anonymous.invalid"

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 144
    const/4 v3, 0x1

    move-object/from16 v17, v2

    move/from16 v18, v3

    goto :goto_0

    .line 141
    :cond_1
    move-object/from16 v17, v2

    move/from16 v18, v3

    .line 146
    .end local v2    # "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "isGroupChat":Z
    .local v17, "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    .local v18, "isGroupChat":Z
    :goto_0
    move-object/from16 v10, p0

    iget-object v2, v10, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    .line 147
    invoke-static {v12}, Lcom/sec/internal/ims/im/NotificationStatus;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 146
    move-object v3, v1

    move-object/from16 v4, v17

    move-object v6, v13

    move-object v7, v14

    move-object v8, v15

    move/from16 v9, v16

    move/from16 v10, v18

    invoke-virtual/range {v2 .. v10}, Lcom/sec/internal/ims/gls/GlsModule;->createInCallLocationShare(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/util/concurrent/Future;

    .line 149
    return-void
.end method

.method private requestRejectLocationShare(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 158
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 159
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 160
    .local v1, "sessionId":J
    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->rejectLocationShare(J)V

    .line 161
    return-void
.end method

.method private requestShareLocationInChat(Landroid/content/Intent;)V
    .locals 26
    .param p1, "intent"    # Landroid/content/Intent;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestShareLocationInChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 75
    .local v1, "extras":Landroid/os/Bundle;
    const-string v0, "chat_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 76
    .local v13, "cid":Ljava/lang/String;
    nop

    .line 77
    const-string v0, "disposition_notification"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 78
    .local v14, "disposition":Ljava/lang/String;
    const-string v0, "location"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Landroid/location/Location;

    .line 79
    .local v15, "location":Landroid/location/Location;
    const-string v0, "label"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 80
    .local v0, "label":Ljava/lang/String;
    const-string v2, "location_type"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 81
    .local v16, "tempLocationType":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    .line 82
    .local v12, "location_type":Ljava/lang/String;
    const-string v2, "1"

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 83
    const/4 v0, 0x0

    move-object/from16 v17, v0

    goto :goto_0

    .line 82
    :cond_0
    move-object/from16 v17, v0

    .line 85
    .end local v0    # "label":Ljava/lang/String;
    .local v17, "label":Ljava/lang/String;
    :goto_0
    nop

    .line 86
    const-string/jumbo v0, "request_message_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 85
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v18

    .line 87
    .local v18, "requestMessageId":Ljava/lang/String;
    const-string v0, "locationLink"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 88
    .local v19, "locationLink":Ljava/lang/String;
    const-string v0, "contactUri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Landroid/net/Uri;

    .line 89
    .local v20, "contactUri":Landroid/net/Uri;
    const-string v0, "maap_traffic_type"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 90
    .local v11, "maapTrafficType":Ljava/lang/String;
    if-eqz v11, :cond_1

    .line 91
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestShareLocationInChat, maapTrafficType = ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_1
    const-string/jumbo v0, "sim_slot_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 95
    .local v10, "slotId":Ljava/lang/String;
    const/4 v0, 0x0

    .line 96
    .local v0, "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    const/4 v2, 0x0

    .line 98
    .local v2, "isGroupChat":Z
    nop

    .line 99
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 98
    const-string v4, "com.samsung.rcs.framework.geolocationshare.action.SHARE_LOCATION_IN_CHAT"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 100
    invoke-virtual/range {v20 .. v20}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    move-object/from16 v22, v0

    move/from16 v21, v2

    goto :goto_1

    .line 101
    :cond_2
    nop

    .line 102
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 101
    const-string v4, "com.samsung.rcs.framework.geolocationshare.action.SHARE_LOCATION_IN_CHAT_GC"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 103
    const/4 v2, 0x1

    move-object/from16 v22, v0

    move/from16 v21, v2

    goto :goto_1

    .line 101
    :cond_3
    move-object/from16 v22, v0

    move/from16 v21, v2

    .line 106
    .end local v0    # "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    .end local v2    # "isGroupChat":Z
    .local v21, "isGroupChat":Z
    .local v22, "ImsContactUri":Lcom/sec/ims/util/ImsUri;
    :goto_1
    const/4 v2, -0x1

    .line 107
    .local v2, "phoneId":I
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 109
    :try_start_0
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v0

    .line 112
    goto :goto_2

    .line 110
    :catch_0
    move-exception v0

    .line 111
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid slot id : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "phoneId= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v2

    goto :goto_3

    .line 107
    :cond_4
    move v0, v2

    .line 115
    .end local v2    # "phoneId":I
    .local v0, "phoneId":I
    :goto_3
    move-object/from16 v9, p0

    iget-object v2, v9, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-static {v14}, Lcom/sec/internal/ims/im/NotificationStatus;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    move v3, v0

    move-object v4, v13

    move-object v6, v15

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    move-object/from16 v9, v19

    move-object/from16 v23, v10

    .end local v10    # "slotId":Ljava/lang/String;
    .local v23, "slotId":Ljava/lang/String;
    move-object/from16 v10, v22

    move-object/from16 v24, v11

    .end local v11    # "maapTrafficType":Ljava/lang/String;
    .local v24, "maapTrafficType":Ljava/lang/String;
    move/from16 v11, v21

    move-object/from16 v25, v12

    .end local v12    # "location_type":Ljava/lang/String;
    .local v25, "location_type":Ljava/lang/String;
    move-object/from16 v12, v24

    invoke-virtual/range {v2 .. v12}, Lcom/sec/internal/ims/gls/GlsModule;->shareLocationInChat(ILjava/lang/String;Ljava/util/Set;Landroid/location/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    .line 118
    return-void
.end method


# virtual methods
.method public handleIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 45
    const-string v0, "com.samsung.rcs.framework.geolocationshare.category.ACTION"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 46
    nop

    .line 47
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 46
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.SHARE_LOCATION_IN_CHAT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 49
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 48
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.SHARE_LOCATION_IN_CHAT_GC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 51
    :cond_0
    nop

    .line 52
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 51
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.CREATE_SHARE_LOCATION_INCALL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 54
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 53
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.CREATE_SHARE_LOCATION_INCALL_GC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 56
    :cond_1
    nop

    .line 57
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 56
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.ACCEPT_SHARE_LOCATION_INCALL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 58
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->requestAcceptLocationShare(Landroid/content/Intent;)V

    goto :goto_2

    .line 59
    :cond_2
    nop

    .line 60
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 59
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.REJECT_SHARE_LOCATION_INCALL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 61
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->requestRejectLocationShare(Landroid/content/Intent;)V

    goto :goto_2

    .line 62
    :cond_3
    nop

    .line 63
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 62
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.START_SHARE_LOCATION_INCALL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 64
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->requestStartLocationShareInCall(Landroid/content/Intent;)V

    goto :goto_2

    .line 66
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 55
    :cond_5
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->requestCreateInCallLocationShare(Landroid/content/Intent;)V

    goto :goto_2

    .line 50
    :cond_6
    :goto_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/gls/GlsTranslation;->requestShareLocationInChat(Landroid/content/Intent;)V

    .line 69
    :cond_7
    :goto_2
    return-void
.end method

.method public onAcceptLocationShareInCallResponse(JZ)V
    .locals 2
    .param p1, "sessionid"    # J
    .param p3, "success"    # Z

    .line 265
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyCreateInCallLocationShareFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 267
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.ACCEPT_LOCATION_SHARE_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 269
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 270
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 271
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 272
    return-void
.end method

.method public onCancelLocationShareInCallResponse(JZ)V
    .locals 2
    .param p1, "sessionid"    # J
    .param p3, "success"    # Z

    .line 288
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCancelLocationShareInCallResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 290
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.CANCEL_LOCATION_SHARE_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 292
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 293
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 294
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 295
    return-void
.end method

.method public onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 451
    return-void
.end method

.method public onCreateInCallLocationShareResponse(Ljava/lang/String;JLjava/lang/String;Z)V
    .locals 4
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "sessionid"    # J
    .param p4, "requestAppId"    # Ljava/lang/String;
    .param p5, "success"    # Z

    .line 252
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreateInCallLocationShareResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 254
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.CREATE_SHARE_LOCATION_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 255
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 256
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 257
    nop

    .line 258
    if-nez p4, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-static {p4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 257
    :goto_0
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 259
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 260
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 261
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 262
    return-void
.end method

.method public onDeleteAllLocationShareResponse(Z)V
    .locals 2
    .param p1, "success"    # Z

    .line 301
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeleteAllLocationShareResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 303
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.DELETE_ALL_LOCATION_SHARE_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 305
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 306
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 308
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 309
    return-void
.end method

.method public onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "resizeLimit"    # J

    .line 446
    return-void
.end method

.method public onFileTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 405
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onFileTransferAttached: call onOutgoingTransferAttached"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->onOutgoingTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 407
    return-void
.end method

.method public onFileTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 401
    return-void
.end method

.method public onFileTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 411
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onFileTransferReceived: call onIncomingTransferUndecided"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->onIncomingTransferUndecided(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 413
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 439
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onImdnNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    invoke-virtual {p0, p1, p4}, Lcom/sec/internal/ims/gls/GlsTranslation;->onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Z)V

    .line 441
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 491
    invoke-virtual {p0, p1, p4}, Lcom/sec/internal/ims/gls/GlsTranslation;->onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Z)V

    .line 492
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Z)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "isGroupChat"    # Z

    .line 373
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onLocationMessageSentNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 376
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 377
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.RECEIVE_LOCATION_NOTIFICATION_STATUS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 378
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 379
    nop

    .line 380
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 379
    const-string v2, "message_notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 381
    nop

    .line 382
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 381
    const-string v2, "message_notification_status_received"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 383
    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 384
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 385
    return-void
.end method

.method public onIncomingLoactionShareInCall(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 3
    .param p1, "transfer"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 335
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onIncomingLoactionShareInCall()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 338
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 339
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.INCOMING_LOCATION_SHARE_INCALL_INVITATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 341
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 342
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 343
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "contactUri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 345
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 346
    return-void
.end method

.method public onLocationShareInCallCompleted(JLcom/sec/internal/ims/im/ImDirection;Z)V
    .locals 3
    .param p1, "sessionid"    # J
    .param p3, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p4, "success"    # Z

    .line 323
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onLocationShareInCallCompleted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 325
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.RECEIVE_LOCATION_SHARE_MESSAGE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 328
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 329
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    const-string/jumbo v2, "sessionDirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 331
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 332
    return-void
.end method

.method public onLocationShareInCallCompleted(JLcom/sec/internal/ims/im/ImDirection;ZLcom/sec/internal/ims/im/MessageBase;)V
    .locals 5
    .param p1, "sessionid"    # J
    .param p3, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p4, "success"    # Z
    .param p5, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 350
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onLocationShareInCallCompleted() with msg"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 352
    .local v0, "intent":Landroid/content/Intent;
    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p3, v1, :cond_0

    .line 353
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.RECEIVE_LOCATION_SHARE_MESSAGE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 355
    :cond_0
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.SENT_LOCATION_SHARE_MESSAGE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 357
    :goto_0
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 358
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 360
    nop

    .line 361
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-wide/16 v1, -0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 360
    :goto_1
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 362
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 364
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v1

    .line 365
    .local v1, "maapTrafficType":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 366
    sget-object v2, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onLocationShareInCallCompleted, maapTrafficType = ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    const-string v2, "maap_traffic_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 369
    :cond_2
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 370
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 466
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->updateExtInfo(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 467
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->onReceiveShareLocationInChatMsg(Lcom/sec/internal/ims/im/MessageBase;Z)V

    .line 468
    return-void
.end method

.method public onMessageSendResponse(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 460
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/gls/GlsTranslation;->onShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 462
    return-void
.end method

.method public onMessageSendResponseFailed(Ljava/lang/String;ILcom/sec/ims/util/ImsUri;ILjava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "messageNumber"    # I
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "reasoncode"    # I
    .param p5, "requestMessageId"    # Ljava/lang/String;

    .line 486
    return-void
.end method

.method public onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 456
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 478
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    .line 479
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    .line 478
    const/4 v4, 0x0

    move-object v0, p0

    move-object v5, p2

    move-object v7, p3

    invoke-virtual/range {v0 .. v7}, Lcom/sec/internal/ims/gls/GlsTranslation;->onReceiveShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZLcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/strategy/IMnoStrategy;Lcom/sec/internal/ims/im/event/Result;)V

    .line 480
    return-void
.end method

.method public onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 472
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    .line 473
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    .line 472
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/sec/internal/ims/gls/GlsTranslation;->onReceiveShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZLcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/strategy/IMnoStrategy;Lcom/sec/internal/ims/im/event/Result;)V

    .line 474
    return-void
.end method

.method public onReceiveShareLocationInChatMsg(Lcom/sec/internal/ims/im/MessageBase;Z)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "isGroupChat"    # Z

    .line 217
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceiveShareLocationInChatMsg()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 220
    .local v0, "midL":Ljava/lang/Long;
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 221
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.samsung.rcs.framework.geolocationshare.action.RECEIVE_LOCATION_SHARE_MESSAGE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 222
    const-string v2, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 223
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "chat_id"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 224
    const-string/jumbo v2, "sessionId"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 225
    const-string v2, "is_group_chat"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 226
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v2

    const-string/jumbo v3, "sessionDirection"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 228
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getSuggestion()Ljava/lang/String;

    move-result-object v2

    .line 229
    .local v2, "suggestion":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 231
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 232
    .local v3, "jsonObj":Lorg/json/JSONObject;
    const-string/jumbo v4, "persistent"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 233
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v4

    .line 237
    .end local v3    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_0

    .line 234
    :catch_0
    move-exception v3

    .line 235
    .local v3, "e":Lorg/json/JSONException;
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    .line 236
    sget-object v4, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "no suggestions "

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    .end local v3    # "e":Lorg/json/JSONException;
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "suggestion = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    const-string v3, "extra_suggestion_text"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 242
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v3

    .line 243
    .local v3, "maapTrafficType":Ljava/lang/String;
    if-eqz v3, :cond_1

    .line 244
    sget-object v4, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onReceiveShareLocationInChatMsg, maapTrafficType = ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    const-string v4, "maap_traffic_type"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 247
    :cond_1
    const/4 v4, 0x1

    invoke-direct {p0, v1, v4}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 248
    return-void
.end method

.method public onReceiveShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZLcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/strategy/IMnoStrategy;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 4
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "requestAppId"    # Ljava/lang/String;
    .param p3, "mid"    # I
    .param p4, "success"    # Z
    .param p5, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p6, "mnoStrategy"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .param p7, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 187
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceiveShareLocationInChatResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 190
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.RECEIVE_SHARE_LOCATION_IN_CHAT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 191
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 192
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 193
    nop

    .line 194
    if-nez p2, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 193
    :goto_0
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 195
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    int-to-long v1, p3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 197
    if-eqz p5, :cond_2

    .line 198
    nop

    .line 199
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I

    move-result v1

    .line 198
    const-string/jumbo v2, "required_action"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 200
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v1, v2, :cond_1

    .line 201
    invoke-virtual {p5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY_CFS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v1, v2, :cond_2

    .line 202
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/ImErrorReason;->FRAMEWORK_ERROR_FALLBACKFAILED:Lcom/sec/internal/ims/im/ImErrorReason;

    .line 203
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    .line 202
    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    :cond_2
    if-eqz p6, :cond_3

    if-eqz p7, :cond_3

    .line 208
    invoke-interface {p6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isDisplayWarnText()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p7}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 209
    invoke-virtual {p7}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImError;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "warn_text"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    :cond_3
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 213
    return-void
.end method

.method public onRejectLocationShareInCallResponse(JZ)V
    .locals 2
    .param p1, "sessionid"    # J
    .param p3, "success"    # Z

    .line 275
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRejectLocationShareInCallResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 277
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.REJECT_LOCATION_SHARE_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 278
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 280
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 281
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 282
    return-void
.end method

.method public onShareLocationInChatResponse(Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 4
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "requestAppId"    # Ljava/lang/String;
    .param p3, "mid"    # I
    .param p4, "success"    # Z

    .line 171
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onShareLocationInChatResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 174
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.SHARE_LOCATION_IN_CHAT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 176
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 177
    nop

    .line 178
    if-nez p2, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 177
    :goto_0
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 179
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 180
    int-to-long v1, p3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sessionId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 182
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 183
    return-void
.end method

.method public onStartLocationShareInCallResponse(JZ)V
    .locals 2
    .param p1, "sessionid"    # J
    .param p3, "success"    # Z

    .line 312
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onStartLocationShareInCallResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 314
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.geolocationshare.action.START_SHARE_LOCATION_INCALL_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 315
    const-string v1, "com.samsung.rcs.framework.geolocationshare.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 316
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 317
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 318
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/gls/GlsTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 319
    return-void
.end method

.method public onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 432
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTransferCanceled: call onTransferCanceled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 434
    return-void
.end method

.method public onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 426
    sget-object v0, Lcom/sec/internal/ims/gls/GlsTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTransferCompleted: call onTransferCompleted"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v0, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/gls/GlsModule;->onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 428
    return-void
.end method

.method public onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 417
    return-void
.end method

.method public onTransferStarted(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 422
    return-void
.end method

.method public requestStartLocationShareInCall(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 164
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 165
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "sessionId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 166
    .local v1, "sessionId":J
    iget-object v3, p0, Lcom/sec/internal/ims/gls/GlsTranslation;->mGlsModule:Lcom/sec/internal/ims/gls/GlsModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/gls/GlsModule;->startLocationShareInCall(J)V

    .line 167
    return-void
.end method
