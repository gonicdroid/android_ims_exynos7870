.class public Lcom/sec/internal/ims/im/ImTranslation;
.super Ljava/lang/Object;
.source "ImTranslation.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IChatEventListener;
.implements Lcom/sec/internal/ims/im/IMessageEventListener;
.implements Lcom/sec/internal/ims/im/IImCacheActionListener;


# static fields
.field private static final DEFAULT_CONTENT_TYPE:Ljava/lang/String; = "text/plain"

.field private static final INNER_RELIABLE_URI:Ljava/lang/String; = "content://com.samsung.rcs.im/getreliableimage/"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mImModule:Lcom/sec/internal/ims/im/ImModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    const-class v0, Lcom/sec/internal/ims/im/ImTranslation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/im/ImModule;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "imImModule"    # Lcom/sec/internal/ims/im/ImModule;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Create ImTranslation."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImTranslation;->mContext:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImModule;->registerChatEventListener(Lcom/sec/internal/ims/im/IChatEventListener;)V

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 63
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1173
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1174
    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;Z)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "isForeground"    # Z

    .line 1177
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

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

    .line 1178
    if-eqz p2, :cond_0

    .line 1179
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1182
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isBMode(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1183
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->OWNER:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_0

    .line 1185
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1187
    :goto_0
    return-void
.end method

.method private static convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 470
    .local p0, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 471
    .local v0, "strList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 472
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v2, :cond_0

    .line 473
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 475
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    goto :goto_0

    .line 476
    :cond_1
    return-object v0
.end method

.method private static convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 460
    .local p0, "list":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 461
    .local v0, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 462
    .local v2, "uriString":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 463
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 465
    .end local v2    # "uriString":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 466
    :cond_1
    return-object v0
.end method

.method private getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .param p1, "extras"    # Landroid/os/Bundle;
    .param p2, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 446
    const-string v0, "extras is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    const-string v0, "key is null"

    invoke-static {p2, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 450
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v0, :cond_0

    .line 451
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 452
    .local v1, "array":[Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 453
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 456
    .end local v1    # "array":[Ljava/lang/String;
    :cond_0
    if-eqz v0, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I
    .locals 4
    .param p1, "state"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 1233
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation$1;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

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

    .line 1243
    return v1

    .line 1241
    :cond_0
    return v2

    .line 1239
    :cond_1
    return v3

    .line 1237
    :cond_2
    return v2

    .line 1235
    :cond_3
    return v1
.end method

.method private reportChatbotAsSpam(Landroid/content/Intent;)V
    .locals 16
    .param p1, "intent"    # Landroid/content/Intent;

    .line 423
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 424
    .local v2, "extras":Landroid/os/Bundle;
    const-string v0, "chatbot_uri"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 425
    .local v3, "chatbotUri":Ljava/lang/String;
    const-string/jumbo v0, "request_id"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 426
    .local v11, "request_id":Ljava/lang/String;
    const-string/jumbo v0, "sim_slot_id"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 427
    .local v12, "slotId":Ljava/lang/String;
    const-string v0, "chatbot_spam_type"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 428
    .local v13, "spamType":Ljava/lang/String;
    const-string v0, "chatbot_free_text"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 430
    .local v14, "freeText":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "reportChatbotAsSpam() uri = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    const-string v0, "messages_id_list"

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v15

    .line 433
    .local v15, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v4, 0x0

    .line 434
    .local v4, "phoneId":I
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 436
    :try_start_0
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v4, v0

    .line 439
    goto :goto_0

    .line 437
    :catch_0
    move-exception v0

    .line 438
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v5, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid slot id : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "phoneId= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v4

    goto :goto_1

    .line 434
    :cond_0
    move v0, v4

    .line 442
    .end local v4    # "phoneId":I
    .local v0, "phoneId":I
    :goto_1
    iget-object v4, v1, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    move v5, v0

    move-object v6, v11

    move-object v8, v15

    move-object v9, v13

    move-object v10, v14

    invoke-virtual/range {v4 .. v10}, Lcom/sec/internal/ims/im/ImModule;->reportChatbotAsSpam(ILjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    return-void
.end method

.method private requestAcceptChat(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 334
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 335
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 336
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "is_accept"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 337
    .local v2, "isAccept":Ljava/lang/Boolean;
    const-string/jumbo v3, "reason"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 338
    .local v3, "reason":I
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v4, v1, v5, v3}, Lcom/sec/internal/ims/im/ImModule;->acceptChat(Ljava/lang/String;ZI)V

    .line 339
    return-void
.end method

.method private requestAddParticipantsToChat(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 102
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestAddParticipantsToChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 104
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 105
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "participants_list"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 107
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 108
    :cond_0
    const/4 v3, 0x0

    sget-object v4, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/ims/im/ImTranslation;->onAddParticipantsFailed(Ljava/lang/String;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 111
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/sec/internal/ims/im/ImModule;->addParticipants(Ljava/lang/String;Ljava/util/List;)V

    .line 112
    return-void
.end method

.method private requestAnswerGcChats(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 357
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 358
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 359
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "invitation_answer"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 360
    .local v2, "answer":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->answerGcSession(Ljava/lang/String;Z)V

    .line 361
    return-void
.end method

.method private requestChangeGroupAlias(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 147
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestChangeGroupAlias()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 149
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 150
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "user_alias"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 151
    .local v2, "alias":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->changeGroupAlias(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    return-void
.end method

.method private requestChangeGroupChatIcon(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 139
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestChangeGroupChatIcon()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 141
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 142
    .local v1, "chatId":Ljava/lang/String;
    const-string v2, "groupchat_icon_path"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 143
    .local v2, "icon_path":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->changeGroupChatIcon(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method private requestChangeGroupChatLeader(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 123
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestChangeGroupChatLeader()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 125
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 126
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "participants_list"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 127
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/sec/internal/ims/im/ImModule;->changeGroupChatLeader(Ljava/lang/String;Ljava/util/List;)V

    .line 128
    return-void
.end method

.method private requestChangeGroupChatSubject(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 131
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestChangeGroupChatSubject()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 133
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 134
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "subject"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 135
    .local v2, "subject":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->changeGroupChatSubject(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method private requestChatbotAnonymize(Landroid/content/Intent;)V
    .locals 10
    .param p1, "intent"    # Landroid/content/Intent;

    .line 403
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 404
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chatbot_anonymize_uri"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 405
    .local v1, "chatbotUri":Ljava/lang/String;
    const-string v2, "chatbot_anonymize_action"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 406
    .local v2, "action":Ljava/lang/String;
    const-string v3, "chatbot_command_id"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 407
    .local v3, "commandId":Ljava/lang/String;
    const-string/jumbo v4, "sim_slot_id"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 408
    .local v4, "slotId":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "requestChatbotAnonymize() uri = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    sget-object v5, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "requestChatbotAnonymize() action = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    const/4 v5, 0x0

    .line 411
    .local v5, "phoneId":I
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 413
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v5, v6

    .line 416
    goto :goto_0

    .line 414
    :catch_0
    move-exception v6

    .line 415
    .local v6, "e":Ljava/lang/NumberFormatException;
    sget-object v7, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Invalid slot id : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    sget-object v6, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "phoneId= "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    :cond_0
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-virtual {v6, v5, v7, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->requestChatbotAnonymize(ILcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    return-void
.end method

.method private requestCloseChat(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 349
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 350
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 351
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "is_dismissGroupChat"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 353
    .local v2, "isDismissGroupChat":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v4, v2}, Lcom/sec/internal/ims/im/ImModule;->closeChat(Ljava/lang/String;ZZ)V

    .line 354
    return-void
.end method

.method private requestCreateChat(Landroid/content/Intent;)V
    .locals 23
    .param p1, "intent"    # Landroid/content/Intent;

    .line 66
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 67
    .local v1, "extras":Landroid/os/Bundle;
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestCreateChat()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    nop

    .line 70
    const-string/jumbo v0, "participants_list"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 71
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string/jumbo v0, "preferred_line"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 72
    .local v14, "preferredLine":Ljava/lang/String;
    const-string/jumbo v0, "subject"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 73
    .local v15, "subject":Ljava/lang/String;
    const-string v0, "content_type"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 74
    .local v16, "sdpContentType":Ljava/lang/String;
    const-string/jumbo v0, "request_thread_id"

    const/4 v3, -0x1

    invoke-virtual {v1, v0, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v17

    .line 75
    .local v17, "threadId":I
    nop

    .line 76
    const-string/jumbo v0, "request_message_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 75
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v18

    .line 77
    .local v18, "requestMessageId":Ljava/lang/String;
    const/4 v0, 0x0

    const-string v3, "is_broadcast_msg"

    invoke-virtual {v1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v19

    .line 78
    .local v19, "isBroadcastMsg":Z
    const-string v3, "is_closed_group_chat"

    invoke-virtual {v1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v20

    .line 80
    .local v20, "isClosedGroupChat":Z
    const-string/jumbo v0, "sim_slot_id"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 81
    .local v13, "slotId":Ljava/lang/String;
    const-string v0, "groupchat_icon_path"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 83
    .local v21, "iconPath":Ljava/lang/String;
    const/4 v3, 0x0

    .line 84
    .local v3, "phoneId":I
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 86
    :try_start_0
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    .end local v3    # "phoneId":I
    .local v0, "phoneId":I
    goto :goto_0

    .line 87
    .end local v0    # "phoneId":I
    .restart local v3    # "phoneId":I
    :catch_0
    move-exception v0

    .line 88
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v4, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid slot id : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    move v0, v3

    .end local v3    # "phoneId":I
    .local v0, "phoneId":I
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "phoneId= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    if-nez v2, :cond_1

    .line 93
    sget-object v6, Lcom/sec/internal/ims/im/ImErrorReason;->INVALID:Lcom/sec/internal/ims/im/ImErrorReason;

    move-object/from16 v3, p0

    move v4, v0

    move/from16 v5, v17

    move-object/from16 v7, v18

    move-object v8, v14

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImTranslation;->onCreateChatFailed(IILcom/sec/internal/ims/im/ImErrorReason;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    return-void

    .line 97
    :cond_1
    move-object/from16 v12, p0

    iget-object v3, v12, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    move v4, v0

    move-object v6, v14

    move-object v7, v15

    move-object/from16 v8, v16

    move/from16 v9, v17

    move-object/from16 v10, v18

    move/from16 v11, v19

    move/from16 v12, v20

    move-object/from16 v22, v13

    .end local v13    # "slotId":Ljava/lang/String;
    .local v22, "slotId":Ljava/lang/String;
    move-object/from16 v13, v21

    invoke-virtual/range {v3 .. v13}, Lcom/sec/internal/ims/im/ImModule;->createChat(ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)Ljava/util/concurrent/Future;

    .line 99
    return-void
.end method

.method private requestDeleteAllChats()V
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->deleteAllChats()Ljava/util/concurrent/FutureTask;

    .line 331
    return-void
.end method

.method private requestDeleteAllMessages(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 372
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 373
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chats_list"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 374
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "isLocalWipeOut"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 376
    .local v2, "isLocalWipe":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->deleteAllMessages(Ljava/util/List;Z)V

    .line 377
    return-void
.end method

.method private requestDeleteChats(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 364
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 365
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chats_list"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 366
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "isLocalWipeOut"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 368
    .local v2, "isLocalWipe":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->deleteChats(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 369
    return-void
.end method

.method private requestDeleteMessages(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 380
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 381
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "messages_list"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 382
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "isLocalWipeOut"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 384
    .local v2, "isLocalWipe":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 385
    return-void
.end method

.method private requestDeliveryTimeout(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 162
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 163
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 164
    .local v1, "chatId":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestDeliveryTimeout() chatId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->receiveDeliveryTimeout(Ljava/lang/String;)V

    .line 166
    return-void
.end method

.method private requestIgnoreIncomingMsgSet(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 179
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestIgnoreIncomingMsgSet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 181
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 182
    .local v1, "chatId":Ljava/lang/String;
    const-string v2, "is_ignore_incoming_msg"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 183
    .local v2, "isIgnore":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->ignoreIncomingMsgSet(Ljava/lang/String;Z)V

    .line 184
    return-void
.end method

.method private requestMessageRevocation(Landroid/content/Intent;)V
    .locals 8
    .param p1, "intent"    # Landroid/content/Intent;

    .line 388
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 389
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 391
    .local v1, "cid":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestMessageRevocation(): chatId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    const-string/jumbo v2, "user_select_result"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    .line 394
    .local v2, "userSelectResult":Z
    const-string/jumbo v3, "user_select_message_type"

    const/4 v4, 0x3

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 395
    .local v3, "userSelectType":I
    const-string v4, "message_id"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 397
    .local v4, "mid":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 398
    if-eqz v4, :cond_0

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 397
    :goto_0
    invoke-virtual {v5, v1, v6, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->requestMessageRevocation(Ljava/lang/String;Ljava/util/List;ZI)V

    .line 400
    return-void
.end method

.method private requestOpenChat(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 342
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 343
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 344
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "invitation_ui"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 345
    .local v2, "hasInvitationUI":Z
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->openChat(Ljava/lang/String;Z)V

    .line 346
    return-void
.end method

.method private requestReadMessage(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 234
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 235
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 236
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "messages_list"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 237
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string/jumbo v3, "update_only_mstore"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 238
    .local v3, "updateOnlyMStore":Z
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v4, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->readMessages(Ljava/lang/String;Ljava/util/List;Z)V

    .line 239
    return-void
.end method

.method private requestRemoveGroupChatParticipants(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 115
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestRemoveGroupChatParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 117
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 118
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "participants_list"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 119
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lcom/sec/internal/ims/im/ImModule;->removeParticipants(Ljava/lang/String;Ljava/util/List;)V

    .line 120
    return-void
.end method

.method private requestReportMessage(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 155
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestReportMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 157
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "messages_list"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 158
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->reportMessages(Ljava/util/ArrayList;)V

    .line 159
    return-void
.end method

.method private requestSendComposingNotification(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 242
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 243
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 244
    .local v1, "cid":Ljava/lang/String;
    const-string v2, "interval"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 245
    .local v2, "interval":I
    const-string v3, "is_typing"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 247
    .local v3, "isTyping":Z
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v4, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->sendComposingNotification(Ljava/lang/String;IZ)V

    .line 248
    return-void
.end method

.method private requestSendMessage(Landroid/content/Intent;)V
    .locals 32
    .param p1, "intent"    # Landroid/content/Intent;

    .line 197
    move-object/from16 v0, p0

    sget-object v1, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "requestSendMessage()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 200
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "chat_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 201
    .local v2, "cid":Ljava/lang/String;
    const-string v3, "message_body"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 202
    .local v19, "body":Ljava/lang/String;
    nop

    .line 203
    const-string v3, "disposition_notification"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 204
    .local v20, "disposition":Ljava/lang/String;
    nop

    .line 205
    const-string v3, "content_type"

    const-string/jumbo v4, "text/plain"

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 206
    .local v21, "contentType":Ljava/lang/String;
    nop

    .line 207
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 206
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v22

    .line 208
    .local v22, "requestMessageId":Ljava/lang/String;
    const-string v3, "message_number"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 209
    .local v23, "messageNumber":I
    const/4 v3, 0x0

    const-string v4, "is_broadcast_msg"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v24

    .line 210
    .local v24, "isBroadcastMsg":Z
    const-string v4, "is_publicAccountMsg"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v25

    .line 212
    .local v25, "isPublicAccountMsg":Z
    if-eqz v25, :cond_0

    .line 213
    const-string/jumbo v4, "publicAccount_Send_Domain"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 214
    .local v4, "publicAccountDomain":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/util/PublicAccountUri;->setPublicAccountDomain(Ljava/lang/String;)V

    .line 216
    .end local v4    # "publicAccountDomain":Ljava/lang/String;
    :cond_0
    const-string v4, "device_name"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 217
    .local v26, "deviceName":Ljava/lang/String;
    const-string/jumbo v4, "reliable_message"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    .line 218
    .local v27, "reliableMessage":Ljava/lang/String;
    const-string v4, "length_type"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    .line 219
    .local v28, "xmsMessage":Ljava/lang/String;
    const-string v4, "group_ccuser_list"

    invoke-direct {v0, v1, v4}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v29

    .line 220
    .local v29, "ccList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v4, "is_temporary"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v30

    .line 221
    .local v30, "isTemporary":Z
    const-string v3, "maap_traffic_type"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 223
    .local v15, "maapTrafficType":Ljava/lang/String;
    if-eqz v15, :cond_1

    .line 224
    sget-object v3, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestSendMessage, maapTrafficType = ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-static/range {v20 .. v20}, Lcom/sec/internal/ims/im/NotificationStatus;->toSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    const/4 v12, 0x0

    .line 230
    invoke-static/range {v29 .. v29}, Lcom/sec/internal/ims/im/ImTranslation;->convertToUriList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v16

    .line 227
    move-object v4, v2

    move-object/from16 v5, v19

    move-object/from16 v7, v21

    move-object/from16 v8, v22

    move/from16 v9, v23

    move/from16 v10, v24

    move/from16 v11, v25

    move-object/from16 v13, v26

    move-object/from16 v14, v27

    move-object/from16 v31, v15

    .end local v15    # "maapTrafficType":Ljava/lang/String;
    .local v31, "maapTrafficType":Ljava/lang/String;
    move-object/from16 v15, v28

    move/from16 v17, v30

    move-object/from16 v18, v31

    invoke-virtual/range {v3 .. v18}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;IZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLjava/lang/String;)Ljava/util/concurrent/Future;

    .line 231
    return-void
.end method


# virtual methods
.method public handleIntent(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1115
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1116
    .local v0, "action":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Received intent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1117
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CREATE_CHAT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1118
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestCreateChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1119
    :cond_0
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.ADD_PARTICIPANTS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestAddParticipantsToChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1121
    :cond_1
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SEND_MESSAGE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1122
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestSendMessage(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1123
    :cond_2
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SEND_TYPING_NOTIFICATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1124
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestSendComposingNotification(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1125
    :cond_3
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.READ_MESSAGE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1126
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestReadMessage(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1127
    :cond_4
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.DELETE_MESSAGES"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1128
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestDeleteMessages(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1129
    :cond_5
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.DELETE_ALL_MESSAGES"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1130
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestDeleteAllMessages(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1131
    :cond_6
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.DELETE_CHATS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1132
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestDeleteChats(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1133
    :cond_7
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.DELETE_ALL_CHATS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1134
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImTranslation;->requestDeleteAllChats()V

    goto/16 :goto_0

    .line 1135
    :cond_8
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.OPEN_CHAT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 1136
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestOpenChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1137
    :cond_9
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CLOSE_CHAT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1138
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestCloseChat(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1139
    :cond_a
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.GET_IS_COMPOSING_ACTIVE_URIS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1140
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestComposingActiveUris(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1141
    :cond_b
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.GET_LAST_MESSAGES_SENT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1142
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestGetLastSentMessages(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1143
    :cond_c
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.ANSWER_GC_CHAT_INVITATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1144
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestAnswerGcChats(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1145
    :cond_d
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.REMOVE_PARTICIPANTS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1146
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestRemoveGroupChatParticipants(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1147
    :cond_e
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUPCHAT_LEADER"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1148
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestChangeGroupChatLeader(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1149
    :cond_f
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_CHAT_SUBJECT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1150
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestChangeGroupChatSubject(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 1151
    :cond_10
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_GROUPCHAT_ICON"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1152
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestChangeGroupChatIcon(Landroid/content/Intent;)V

    goto :goto_0

    .line 1153
    :cond_11
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUP_ALIAS"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 1154
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestChangeGroupAlias(Landroid/content/Intent;)V

    goto :goto_0

    .line 1155
    :cond_12
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.REPORT_MESSAGES"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 1156
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestReportMessage(Landroid/content/Intent;)V

    goto :goto_0

    .line 1157
    :cond_13
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.DELIVERY_TIMEOUT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1158
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestDeliveryTimeout(Landroid/content/Intent;)V

    goto :goto_0

    .line 1159
    :cond_14
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.IGNORE_INCOMING_MESSAGE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 1160
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestIgnoreIncomingMsgSet(Landroid/content/Intent;)V

    goto :goto_0

    .line 1161
    :cond_15
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.MESSAGE_REVOKE_REQUEST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1162
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestMessageRevocation(Landroid/content/Intent;)V

    goto :goto_0

    .line 1163
    :cond_16
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.ACCEPT_CHAT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1164
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestAcceptChat(Landroid/content/Intent;)V

    goto :goto_0

    .line 1165
    :cond_17
    const-string v1, "com.samsung.rcs.framework.chatbot.action.CHATBOT_ANONYMIZE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1166
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->requestChatbotAnonymize(Landroid/content/Intent;)V

    goto :goto_0

    .line 1167
    :cond_18
    const-string v1, "com.samsung.rcs.framework.chatbot.action.REPORT_CHATBOT_AS_SPAM"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1168
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->reportChatbotAsSpam(Landroid/content/Intent;)V

    .line 1170
    :cond_19
    :goto_0
    return-void
.end method

.method public notifyComposingActiveUris(Ljava/lang/String;Ljava/util/Set;)V
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 267
    .local p2, "composingActiveUris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyComposingActiveUris()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 269
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.GET_IS_COMPOSING_ACTIVE_URIS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 270
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 271
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 272
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 273
    .local v1, "listComposingUri":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    if-eqz p2, :cond_0

    .line 274
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v1, v2

    .line 276
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    .line 277
    invoke-static {v1}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 276
    const-string v3, "composing_uri_list"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 278
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 279
    return-void
.end method

.method public notifyLastSentMessagesStatus(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;)V"
        }
    .end annotation

    .line 282
    .local p1, "messages":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyLastSentMessagesStatus()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 284
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.GET_LAST_MESSAGES_SENT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 285
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 286
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 287
    .local v1, "extras":Landroid/os/Bundle;
    nop

    .line 288
    if-eqz p1, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 287
    :goto_0
    const-string v3, "last_sent_messages_status"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 289
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 290
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 291
    return-void
.end method

.method public onAddParticipantsFailed(Ljava/lang/String;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 727
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 728
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.ADD_PARTICIPANTS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 729
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 730
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 731
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 732
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 733
    if-eqz p2, :cond_0

    .line 734
    nop

    .line 735
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    .line 734
    const-string/jumbo v2, "participants_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 737
    :cond_0
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 738
    return-void
.end method

.method public onAddParticipantsSucceeded(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 711
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onAddParticipantsSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 712
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 714
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 715
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.ADD_PARTICIPANTS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 716
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 717
    const/4 v1, 0x1

    const-string/jumbo v2, "response_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 718
    const-string v2, "chat_id"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 719
    nop

    .line 720
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v2

    .line 719
    const-string/jumbo v3, "participants_list"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 721
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 722
    return-void
.end method

.method public onChangeGroupAliasFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 873
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupAliasFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 875
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUP_ALIAS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 876
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 877
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 878
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 879
    const-string/jumbo v1, "user_alias"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 880
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 881
    return-void
.end method

.method public onChangeGroupAliasSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;

    .line 862
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupAliasSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 864
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUP_ALIAS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 865
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 866
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 867
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 868
    const-string/jumbo v1, "user_alias"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 869
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 870
    return-void
.end method

.method public onChangeGroupChatIconFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 850
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatIconFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 851
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 852
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_GROUPCHAT_ICON_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 853
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 854
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 855
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 856
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 857
    const-string v1, "groupchat_icon_path"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 858
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 859
    return-void
.end method

.method public onChangeGroupChatIconSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;

    .line 838
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatIconSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 840
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_GROUPCHAT_ICON_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 841
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 842
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 843
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 844
    const-string v1, "groupchat_icon_path"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 845
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 846
    return-void
.end method

.method public onChangeGroupChatLeaderFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 802
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatLeaderFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 804
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUPCHAT_LEADER_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 805
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 806
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 807
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 808
    nop

    .line 809
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    .line 808
    const-string/jumbo v2, "participants_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 810
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 811
    return-void
.end method

.method public onChangeGroupChatLeaderSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 787
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatLeaderSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 789
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 790
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CHANGE_GROUPCHAT_LEADER_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 791
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 792
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 793
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 794
    nop

    .line 795
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    .line 794
    const-string/jumbo v2, "participants_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 796
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 797
    return-void
.end method

.method public onChangeGroupChatSubjectFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 826
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatSubjectFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 828
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_CHAT_SUBJECT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 829
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 830
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 831
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 832
    const-string/jumbo v1, "subject"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 833
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 834
    return-void
.end method

.method public onChangeGroupChatSubjectSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;

    .line 814
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChangeGroupChatSubjectSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 816
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SET_CHAT_SUBJECT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 817
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 818
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 819
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 820
    const-string/jumbo v1, "subject"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 821
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 822
    return-void
.end method

.method public onChatClosed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 607
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChatClosed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    invoke-static {p3}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_CHAT_CLOSED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 612
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 613
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 614
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 615
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 616
    return-void
.end method

.method public onChatInvitationReceived(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 7
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 661
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChatInvitationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->needToUseGroupChatInvitationUI()Z

    move-result v0

    const-string/jumbo v1, "remote_uri"

    const-string v2, "content_type"

    const-string/jumbo v3, "subject"

    const-string v4, "chat_id"

    const/4 v5, 0x1

    if-eqz v0, :cond_1

    .line 667
    new-instance v0, Landroid/content/Intent;

    const-string v6, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_GROUPCHAT_SESSION"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 669
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 670
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 671
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getSdpContentType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 672
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 673
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 675
    :cond_0
    invoke-direct {p0, v0, v5}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    goto/16 :goto_1

    .line 678
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v6, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_CHAT_INVITATION"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 680
    .restart local v0    # "intent":Landroid/content/Intent;
    const-string v6, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 681
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 682
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 683
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getSdpContentType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 684
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiatorAlias()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "user_alias"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 685
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getIsTokenUsed()Z

    move-result v2

    const-string v3, "is_token_used"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 686
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 687
    nop

    .line 688
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 687
    const-string/jumbo v3, "preferred_line"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 691
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isClosedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v2

    .line 692
    .local v2, "isClosedGroupChat":Z
    const-string v3, "is_closed_group_chat"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 693
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->isChatbotManualAcceptUsed()Z

    move-result v3

    const-string v4, "is_bot"

    if-eqz v3, :cond_3

    .line 694
    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 695
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 696
    sget-object v3, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "session.getInitiator="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "service_id"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 700
    :cond_3
    const/4 v3, 0x0

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 702
    :cond_4
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 703
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getInitiator()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 705
    :cond_5
    invoke-direct {p0, v0, v5}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 707
    .end local v2    # "isClosedGroupChat":Z
    :goto_1
    return-void
.end method

.method public onChatSubjectUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSubjectData;)V
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subjectData"    # Lcom/sec/internal/ims/im/ImSubjectData;

    .line 620
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChatSubjectUpdated()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_CHAT_SUBJECT_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 624
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 625
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSubjectData;->getSubject()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "subject"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 626
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSubjectData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 627
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSubjectData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 626
    :goto_0
    const-string/jumbo v3, "subject_participant"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 628
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSubjectData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 629
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSubjectData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    nop

    .line 628
    :goto_1
    const-string/jumbo v1, "subject_timestamp"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 630
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 631
    return-void
.end method

.method public onChatUpdateState(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 603
    return-void
.end method

.method public onComposingNotificationReceived(Ljava/lang/String;ZLcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "isGroupChat"    # Z
    .param p3, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "userAlias"    # Ljava/lang/String;
    .param p5, "isTyping"    # Z
    .param p6, "interval"    # I

    .line 578
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onComposingNotificationReceived"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_TYPING_NOTIFICATION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 581
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 583
    if-nez p3, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string/jumbo v2, "participant"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 584
    const-string v1, "interval"

    invoke-virtual {v0, v1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 585
    const-string v1, "is_typing"

    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 586
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 587
    const-string/jumbo v1, "user_alias"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 589
    :cond_1
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 590
    return-void
.end method

.method public onCreateChatFailed(IILcom/sec/internal/ims/im/ImErrorReason;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "threadId"    # I
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .param p4, "requestMessageId"    # Ljava/lang/String;
    .param p5, "preferredLine"    # Ljava/lang/String;

    .line 501
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreateChatFailed(), notifyError : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 503
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CREATE_CHAT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 504
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 505
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 506
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 507
    const-string/jumbo v1, "request_thread_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 508
    nop

    .line 509
    if-nez p4, :cond_0

    const-wide/16 v1, -0x1

    goto :goto_0

    :cond_0
    invoke-static {p4}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 508
    :goto_0
    const-string/jumbo v3, "request_message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 510
    if-eqz p5, :cond_1

    .line 511
    const-string/jumbo v1, "preferred_line"

    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 513
    :cond_1
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sim_slot_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 514
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 515
    return-void
.end method

.method public onCreateChatSucceeded(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 5
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;

    .line 481
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreateChatSucceeded(), notify, chat : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 483
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.CREATE_CHAT_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 484
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 485
    const/4 v1, 0x1

    const-string/jumbo v2, "response_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 486
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "chat_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 487
    new-instance v2, Ljava/util/ArrayList;

    .line 488
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 487
    const-string/jumbo v3, "participants_list"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 489
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getThreadId()I

    move-result v2

    const-string/jumbo v3, "request_thread_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 490
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "subject"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 491
    nop

    .line 492
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-wide/16 v2, -0x1

    goto :goto_0

    .line 493
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    .line 492
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 491
    :goto_0
    const-string/jumbo v4, "request_message_id"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 494
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v2

    const-string/jumbo v3, "sim_slot_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 495
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 496
    return-void
.end method

.method public onDeviceOutOfMemory()V
    .locals 2

    .line 593
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeviceOutOfMemory()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.OUT_OF_MEMORY_ERROR"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 595
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 596
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 597
    return-void
.end method

.method public onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 635
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onGroupChatIconUpdated()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_GROUPCHAT_ICON_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 639
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 640
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v1

    const-string v2, "groupchat_icon_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 641
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImIconData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const-string v2, "groupchat_icon_participant"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 642
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImIconData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    const-string v2, "groupchat_icon_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 643
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 644
    return-void
.end method

.method public onGroupChatLeaderUpdated(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "leaderParticipant"    # Ljava/lang/String;

    .line 1249
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onGroupChatLeaderUpdated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_GROUPCHAT_LEADER_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1252
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1254
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1255
    .local v1, "leaderList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1256
    const-string/jumbo v2, "participants_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1257
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1258
    return-void
.end method

.method public onIgnoreIncomingMsgSetResponse(Ljava/lang/String;Z)V
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "isSuccess"    # Z

    .line 187
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onIgnoreIncomingMsgSetResponse"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 189
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.IGNORE_INCOMING_MESSAGE_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 191
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 192
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 193
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 194
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 1049
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSentNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1051
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_MESSAGE_NOTIFICATION_STATUS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1052
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1053
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1054
    nop

    .line 1055
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 1054
    const-string v2, "message_notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1056
    nop

    .line 1057
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 1056
    const-string v2, "message_notification_status_received"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1058
    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1059
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1060
    return-void
.end method

.method public onMessageInserted(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 8
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 884
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageInserted()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    const-string v0, "msg is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_MESSAGE_INSERTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 888
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 889
    .local v1, "messageId":Ljava/lang/Long;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    .line 890
    .local v2, "chatId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getReliableMessage()Ljava/lang/String;

    move-result-object v3

    .line 891
    .local v3, "reliableMessage":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    .line 892
    .local v4, "type":Lcom/sec/internal/ims/im/MessageBase$Type;
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-eq v4, v5, :cond_2

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-eq v4, v5, :cond_2

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-eq v4, v5, :cond_2

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Type;->SYSTEM:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v4, v5, :cond_0

    goto :goto_0

    .line 900
    :cond_0
    const-string v5, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 901
    const-string v5, "message_id"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 902
    const-string v5, "chat_id"

    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 903
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v5

    const-string v6, "message_type"

    invoke-virtual {v0, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 904
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v5

    const-string v6, "message_direction"

    invoke-virtual {v0, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 905
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getServiceTag()Ljava/lang/String;

    move-result-object v5

    const-string v6, "message_service"

    invoke-virtual {v0, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 906
    const/4 v5, 0x1

    if-eqz v3, :cond_1

    .line 907
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "content://com.samsung.rcs.im/getreliableimage/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x2f

    .line 908
    invoke-virtual {v3, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 909
    .local v6, "uri":Ljava/lang/String;
    const-string/jumbo v7, "reliable_message"

    invoke-virtual {v0, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 911
    .end local v6    # "uri":Ljava/lang/String;
    :cond_1
    invoke-direct {p0, v0, v5}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 912
    return-void

    .line 897
    :cond_2
    :goto_0
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 11
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 971
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 972
    const-string v0, "message is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    .line 975
    .local v0, "cid":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getReliableMessage()Ljava/lang/String;

    move-result-object v1

    .line 976
    .local v1, "reliableMessage":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 977
    .local v2, "mid":Ljava/lang/Long;
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_NEW_MESSAGE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 978
    .local v3, "intent":Landroid/content/Intent;
    const-string v4, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 979
    const-string v4, "chat_id"

    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 980
    const-string v4, "message_id"

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 982
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v4

    .line 983
    .local v4, "type":I
    const-string v5, "message_type"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 985
    if-eqz p2, :cond_0

    .line 986
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    const-string v6, "is_group_chat"

    invoke-virtual {v3, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 988
    :cond_0
    iget-object v5, p1, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v5, :cond_1

    .line 989
    iget-object v5, p1, Lcom/sec/internal/ims/im/MessageBase;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "preferred_line"

    invoke-virtual {v3, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 992
    :cond_1
    iget-object v5, p1, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 993
    iget-object v5, p1, Lcom/sec/internal/ims/im/MessageBase;->mDeviceName:Ljava/lang/String;

    const-string v6, "device_name"

    invoke-virtual {v3, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 996
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isRoutingMsg()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 997
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isRoutingMsg()Z

    move-result v5

    const-string v6, "is_routingMsg"

    invoke-virtual {v3, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 998
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->NONE:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    if-eq v5, v6, :cond_3

    .line 999
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRoutingType()Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase$RoutingType;->getId()I

    move-result v5

    const-string/jumbo v6, "routing_msg_type"

    invoke-virtual {v3, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1003
    :cond_3
    const/4 v5, 0x1

    if-eqz v1, :cond_4

    .line 1004
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "content://com.samsung.rcs.im/getreliableimage/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x2f

    .line 1005
    invoke-virtual {v1, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1006
    .local v6, "uri":Ljava/lang/String;
    const-string/jumbo v7, "reliable_message"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1009
    .end local v6    # "uri":Ljava/lang/String;
    :cond_4
    iget-object v6, p1, Lcom/sec/internal/ims/im/MessageBase;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v6

    const-string v7, "message_direction"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1011
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v6

    if-eqz v6, :cond_5

    instance-of v6, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v6, :cond_5

    .line 1012
    move-object v6, p1

    check-cast v6, Lcom/sec/internal/ims/im/ImMessage;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImMessage;->getGroupCcListUri()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 1013
    move-object v6, p1

    check-cast v6, Lcom/sec/internal/ims/im/ImMessage;

    .line 1014
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImMessage;->getGroupCcListUri()Ljava/util/Set;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v6

    .line 1013
    const-string v7, "group_ccuser_list"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1018
    :cond_5
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v6, v7, :cond_7

    .line 1019
    nop

    .line 1020
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    if-nez v6, :cond_6

    const-string v6, ""

    goto :goto_0

    :cond_6
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1019
    :goto_0
    const-string v7, "from"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1023
    :cond_7
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getSuggestion()Ljava/lang/String;

    move-result-object v6

    .line 1024
    .local v6, "suggestion":Ljava/lang/String;
    if-eqz v6, :cond_8

    .line 1026
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1027
    .local v7, "jsonObj":Lorg/json/JSONObject;
    const-string/jumbo v8, "persistent"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 1028
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v8

    .line 1032
    .end local v7    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_1

    .line 1029
    :catch_0
    move-exception v7

    .line 1030
    .local v7, "e":Lorg/json/JSONException;
    invoke-virtual {v7}, Lorg/json/JSONException;->printStackTrace()V

    .line 1031
    sget-object v8, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v9, "no suggestions "

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    .end local v7    # "e":Lorg/json/JSONException;
    :goto_1
    sget-object v7, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "suggestion = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1034
    const-string v7, "extra_suggestion_text"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1037
    :cond_8
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v7

    .line 1038
    .local v7, "maapTrafficType":Ljava/lang/String;
    if-eqz v7, :cond_9

    .line 1039
    sget-object v8, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onMessageReceived, maapTrafficType = ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "]"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    const-string v8, "maap_traffic_type"

    invoke-virtual {v3, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1043
    :cond_9
    invoke-direct {p0, v3, v5}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1044
    return-void
.end method

.method public onMessageReportResponse(Ljava/lang/Long;Z)V
    .locals 3
    .param p1, "messageId"    # Ljava/lang/Long;
    .param p2, "isSuccess"    # Z

    .line 169
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageReportResponse, messageId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", res="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.REPORT_MESSAGES_RESPONSE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 172
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 173
    const-string v1, "message_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 174
    const-string/jumbo v1, "response_status"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 175
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 176
    return-void
.end method

.method public onMessageRevokeTimerExpired(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1064
    .local p2, "messageIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageRevokeTimerExpired(): chatId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " messageIds = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1067
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.MESSAGE_REVOKE_TIMER_EXPIRED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1068
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1069
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v2, "messages_id_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putIntegerArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1071
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1072
    return-void
.end method

.method public onMessageSendResponse(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 931
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendResponse()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 935
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SEND_MESSAGE_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 936
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 937
    const/4 v1, 0x1

    const-string/jumbo v2, "response_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 938
    nop

    .line 939
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-wide/16 v2, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 938
    :goto_0
    const-string/jumbo v4, "request_message_id"

    invoke-virtual {v0, v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 940
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "message_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 941
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 942
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "preferred_line"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 944
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onMessageSendResponse: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 945
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 946
    return-void
.end method

.method public onMessageSendResponseFailed(Ljava/lang/String;ILcom/sec/ims/util/ImsUri;ILjava/lang/String;)V
    .locals 6
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "messageNumber"    # I
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "reasonCode"    # I
    .param p5, "requestMessageId"    # Ljava/lang/String;

    .line 951
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageSendResponseFailed(): reasonCode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " requestMessageId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 954
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SEND_MESSAGE_RESPONSE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 955
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 956
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 957
    const-string v1, "message_number"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 958
    const-string v1, "error_reason"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 959
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 960
    nop

    .line 961
    const-wide/16 v1, -0x1

    if-nez p5, :cond_0

    move-wide v3, v1

    goto :goto_0

    :cond_0
    invoke-static {p5}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 960
    :goto_0
    const-string/jumbo v5, "request_message_id"

    invoke-virtual {v0, v5, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 962
    const-string v3, "message_id"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 963
    if-eqz p3, :cond_1

    .line 964
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "preferred_line"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 966
    :cond_1
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 967
    return-void
.end method

.method public onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 916
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendResponseTimeout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    const-string v0, "msg is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.SEND_MESSAGE_RESPONSE_TAKETOOLONG"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 920
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 921
    .local v1, "messageId":Ljava/lang/Long;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    .line 923
    .local v2, "chatId":Ljava/lang/String;
    const-string v3, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 924
    const-string v3, "message_id"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 925
    const-string v3, "chat_id"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 926
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 927
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 538
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    const-string v0, "message is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 543
    .local v0, "messageId":Ljava/lang/Long;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_SEND_MESSAGE_RESPONSE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 544
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 545
    const-string v2, "message_id"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 546
    const-string/jumbo v2, "response_status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 547
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 548
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getErrorReasonForStrategyResponse(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 549
    :cond_0
    const/4 v2, 0x0

    .line 547
    :goto_0
    const-string v3, "error_reason"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 550
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    if-eqz v2, :cond_2

    if-eqz p3, :cond_2

    .line 551
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isDisplayBotError()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 552
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/SipResponse;->getId()I

    move-result v2

    const-string/jumbo v3, "sip_error"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 554
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isDisplayWarnText()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 555
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImError;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "warn_text"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 558
    :cond_2
    nop

    .line 559
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    const-wide/16 v2, -0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 558
    :goto_1
    const-string/jumbo v4, "request_message_id"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 560
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isBroadcastMsg()Z

    move-result v2

    const-string v3, "is_broadcast_msg"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 561
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 562
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "preferred_line"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 564
    :cond_4
    const-string/jumbo v2, "required_action"

    if-eqz p2, :cond_5

    .line 565
    nop

    .line 566
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImTranslation;->getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I

    move-result v3

    .line 565
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 567
    nop

    .line 568
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getErrorNotificationId()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$ErrorNotificationId;->ordinal()I

    move-result v2

    .line 567
    const-string v3, "error_notification_id"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_2

    .line 570
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImTranslation;->getRequiredAction(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 572
    :goto_2
    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 573
    return-void
.end method

.method public onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 6
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 519
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingSucceeded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    const-string v0, "message is null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 524
    .local v0, "messageId":Ljava/lang/Long;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_SEND_MESSAGE_RESPONSE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 525
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 526
    const-string v2, "message_id"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 527
    const/4 v2, 0x1

    const-string/jumbo v3, "response_status"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 528
    nop

    .line 529
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const-wide/16 v3, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRequestMessageId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 528
    :goto_0
    const-string/jumbo v5, "request_message_id"

    invoke-virtual {v1, v5, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 530
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isBroadcastMsg()Z

    move-result v3

    const-string v4, "is_broadcast_msg"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 531
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 532
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "preferred_line"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 534
    :cond_1
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 535
    return-void
.end method

.method public onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 648
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantAliasUpdated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_PARTICIPANT_ALIAS_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 652
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 653
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "participant"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 654
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "participant_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 655
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "user_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 656
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 657
    return-void
.end method

.method public onParticipantDeleted(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 3
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1095
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantDeleted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_PARTICIPANT_DELETED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1098
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1099
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "participant"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1100
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "participant_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1101
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v1

    const-string/jumbo v2, "participant_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1102
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "user_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1103
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1104
    return-void
.end method

.method public onParticipantDeleted(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/im/ImParticipantData;",
            ">;)V"
        }
    .end annotation

    .line 1107
    .local p1, "participantsData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/im/ImParticipantData;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantDeleted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_PARTICIPANTS_DELETED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1110
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "participants_list"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1111
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1112
    return-void
.end method

.method public onParticipantInserted(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 3
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1075
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantInserted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1077
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_PARTICIPANT_INSERTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1078
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1079
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "participant"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1080
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "participant_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 1081
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v1

    const-string/jumbo v2, "participant_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1082
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "user_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1083
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1084
    return-void
.end method

.method public onParticipantInserted(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/im/ImParticipantData;",
            ">;)V"
        }
    .end annotation

    .line 1087
    .local p1, "participantsData":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/im/ImParticipantData;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onParticipantInserted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.RECEIVE_PARTICIPANTS_INSERTED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1090
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "participants_list"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1091
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 1092
    return-void
.end method

.method public onParticipantsAdded(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 773
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onParticipantsJoined(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 778
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onParticipantsLeft(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 783
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onRemoveParticipantsFailed(Ljava/lang/String;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 758
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRemoveParticipantsFailed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 759
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 760
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.REMOVE_PARTICIPANTS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 761
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 762
    const-string/jumbo v1, "response_status"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 763
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 764
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImErrorReason;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error_reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 765
    nop

    .line 766
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    .line 765
    const-string/jumbo v2, "participants_list"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 767
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 768
    return-void
.end method

.method public onRemoveParticipantsSucceeded(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 742
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRemoveParticipantsSucceeded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 745
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 746
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.action.REMOVE_PARTICIPANTS_RESPONSE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 747
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 748
    const/4 v1, 0x1

    const-string/jumbo v2, "response_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 749
    const-string v2, "chat_id"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 750
    nop

    .line 751
    invoke-static {p2}, Lcom/sec/internal/ims/im/ImTranslation;->convertToStringList(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v2

    .line 750
    const-string/jumbo v3, "participants_list"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 752
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;Z)V

    .line 753
    return-void
.end method

.method public onReportChatbotAsSpamRespReceived(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "isSuccess"    # Z
    .param p3, "requestId"    # Ljava/lang/String;

    .line 318
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReportChatbotAsSpamRespReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.chatbot.action.REPORT_CHATBOT_AS_SPAM_RESPONSE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 320
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 321
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 322
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "chatbot_uri"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    const-string/jumbo v2, "response_status"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 324
    const-string/jumbo v2, "request_id"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 326
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 327
    return-void
.end method

.method public onRequestChatbotAnonymizeNotiReceived(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "result"    # Ljava/lang/String;
    .param p3, "commandId"    # Ljava/lang/String;

    .line 306
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChatbotAnonymizeNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.chatbot.action.CHATBOT_ANONYMIZE_NOTIFICATION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 308
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 309
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 310
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "chatbot_anonymize_uri"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    const-string v2, "chatbot_anonymize_result"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    const-string v2, "chatbot_command_id"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 314
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 315
    return-void
.end method

.method public onRequestChatbotAnonymizeResponse(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "isSuccess"    # Z
    .param p3, "commandId"    # Ljava/lang/String;

    .line 294
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onChatbotAnonymizeNotificationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.rcs.framework.chatbot.action.CHATBOT_ANONYMIZE_RESPONSE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 296
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.rcs.framework.instantmessaging.category.ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 297
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 298
    .local v1, "extras":Landroid/os/Bundle;
    const-string v2, "chatbot_anonymize_uri"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    const-string/jumbo v2, "response_status"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 300
    const-string v2, "chatbot_command_id"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 302
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 303
    return-void
.end method

.method public requestComposingActiveUris(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 251
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "requestComposingActiveUris()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 253
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 254
    .local v1, "cid":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getComposingActiveUris(Ljava/lang/String;)V

    .line 255
    return-void
.end method

.method public requestGetLastSentMessages(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 258
    sget-object v0, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestGetLastSentMessages():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 261
    .local v0, "extras":Landroid/os/Bundle;
    const-string/jumbo v1, "request_ids"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->getArrayList(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 262
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lcom/sec/internal/ims/im/ImTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestGetLastSentMessages(): REQUEST_MESSAGES_LIST size:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImTranslation;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getLastSentMessagesStatus(Ljava/util/List;)V

    .line 264
    return-void
.end method

.method public updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 1191
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 1192
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->onMessageInserted(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1194
    :cond_0
    return-void
.end method

.method public updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation

    .line 1198
    .local p1, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 1199
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 1200
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImTranslation;->onMessageInserted(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1201
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 1203
    :cond_0
    return-void
.end method

.method public updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 1208
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 1209
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->onParticipantInserted(Lcom/sec/internal/ims/im/ImParticipant;)V

    goto :goto_0

    .line 1210
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_1

    .line 1211
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImTranslation;->onParticipantDeleted(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1213
    :cond_1
    :goto_0
    return-void
.end method

.method public updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 10
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation

    .line 1218
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-eq p2, v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_3

    .line 1219
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1220
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/im/ImParticipantData;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1221
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    new-instance v9, Lcom/sec/ims/im/ImParticipantData;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1222
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v6

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v7

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v8

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/sec/ims/im/ImParticipantData;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 1221
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1223
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1224
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v1, :cond_2

    .line 1225
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->onParticipantInserted(Ljava/util/ArrayList;)V

    goto :goto_1

    .line 1227
    :cond_2
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImTranslation;->onParticipantDeleted(Ljava/util/ArrayList;)V

    .line 1230
    .end local v0    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/im/ImParticipantData;>;"
    :cond_3
    :goto_1
    return-void
.end method
