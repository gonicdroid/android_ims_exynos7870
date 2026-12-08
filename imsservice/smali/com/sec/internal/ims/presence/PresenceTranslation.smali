.class public Lcom/sec/internal/ims/presence/PresenceTranslation;
.super Ljava/lang/Object;
.source "PresenceTranslation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "PresenceTranslation"


# instance fields
.field mPresence:Lcom/sec/internal/ims/presence/PresenceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;)V
    .locals 1
    .param p1, "module"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 41
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 42
    return-void
.end method


# virtual methods
.method public addContactToSpecificUserList(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 382
    const-string v0, "PresenceTranslation"

    const-string v1, "addContactToSpecificUserList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 386
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 387
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    return-void

    .line 390
    :cond_0
    const/4 v0, 0x0

    .line 392
    .local v0, "listType":Lcom/sec/ims/presence/Constants$ListType;
    const-string v2, "list_type"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 398
    :cond_1
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 399
    goto :goto_0

    .line 414
    :cond_2
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 415
    goto :goto_0

    .line 406
    :cond_3
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 407
    goto :goto_0

    .line 410
    :cond_4
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 411
    goto :goto_0

    .line 394
    :cond_5
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 395
    goto :goto_0

    .line 402
    :cond_6
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 403
    nop

    .line 421
    :goto_0
    const-string v2, "contact_uri"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 423
    .local v2, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_7

    .line 424
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v0, v4, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->addContactToSpecificList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;Landroid/os/Message;)V

    .line 426
    :cond_7
    return-void
.end method

.method public block(Landroid/content/Intent;)V
    .locals 4
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 504
    const-string v0, "PresenceTranslation"

    const-string v1, "block:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 507
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 508
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    return-void

    .line 512
    :cond_0
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 514
    .local v0, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->block(Lcom/sec/ims/util/ImsUri;)V

    .line 515
    return-void
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleIntent: action "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceTranslation"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.ADD_CONTACT_TO_SPECIFIC_USER_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 571
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->addContactToSpecificUserList(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 572
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.BLOCK"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 573
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->block(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 574
    :cond_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.INVITE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 575
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->invite(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 576
    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.PUBLISH_MY_INFORMATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 578
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->publishMyInformation(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 579
    :cond_3
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.PUT_PERMANENT_MY_INFORMATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 581
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->putPermanentMyInformation(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 582
    :cond_4
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.REMOVE_CONTACT_FROM_SPECIFIC_USER_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 584
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->removeContactFromSpecificUserList(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 585
    :cond_5
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.RESPOND_TO_INVITATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 587
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->respondToInvitation(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 588
    :cond_6
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.REVOKE"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 589
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->revoke(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 590
    :cond_7
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.SUBSCRIBE_FRIEND"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 592
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->subscribeFriend(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 593
    :cond_8
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.SUBSCRIBE_FRIEND_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 595
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->subscribeFriendList(Landroid/content/Intent;)V

    goto :goto_0

    .line 596
    :cond_9
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.SUBSCRIBE_SPECIFIC_USER_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 598
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->subscribeSpecificUserList(Landroid/content/Intent;)V

    goto :goto_0

    .line 599
    :cond_a
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.SUBSCRIBE_SPECIFIC_USER"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 601
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->subscribeSpecificUser(Landroid/content/Intent;)V

    goto :goto_0

    .line 602
    :cond_b
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.UNBLOCK"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 603
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->unblock(Landroid/content/Intent;)V

    goto :goto_0

    .line 604
    :cond_c
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.UNSUBSCRIBE_FRIEND_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 606
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->unsubscribeFriendList(Landroid/content/Intent;)V

    goto :goto_0

    .line 607
    :cond_d
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.UNSUBSCRIBE_SPECIFIC_USER_LIST"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 609
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->unsubscribeSpecificUserList(Landroid/content/Intent;)V

    goto :goto_0

    .line 610
    :cond_e
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.rcs.presence.action.UNSUBSCRIBE_USER"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 612
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceTranslation;->unsubscribeUser(Landroid/content/Intent;)V

    .line 614
    :cond_f
    :goto_0
    return-void
.end method

.method public invite(Landroid/content/Intent;)V
    .locals 4
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 476
    const-string v0, "PresenceTranslation"

    const-string v1, "invite:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 479
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 480
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    return-void

    .line 484
    :cond_0
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 486
    .local v0, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->invite(Lcom/sec/ims/util/ImsUri;)V

    .line 487
    return-void
.end method

.method public publishMyInformation(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 319
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "publishMyInformation:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 322
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 323
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    return-void

    .line 327
    :cond_0
    const-string/jumbo v2, "sim_slot_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 328
    .local v2, "slotId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    .line 329
    .local v3, "phoneId":I
    if-eqz v2, :cond_1

    const-string v4, ""

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 330
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 331
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "phoneId= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    :cond_1
    new-instance v0, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v0, v3}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    .line 335
    .local v0, "info":Lcom/sec/ims/presence/PresenceInfo;
    const-string v4, "activities"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setActivities(Ljava/lang/String;)V

    .line 336
    const-string v4, "avatar_local_uri"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setAvatarUri(Ljava/lang/String;)V

    .line 337
    const-string v4, "birthday"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setBirthday(Ljava/lang/String;)V

    .line 338
    const-string v4, "cyworld"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setCyworld(Ljava/lang/String;)V

    .line 339
    const-string v4, "display_name"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setDisplayName(Ljava/lang/String;)V

    .line 340
    const-string v4, "email"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setEmail(Ljava/lang/String;)V

    .line 341
    const-string v4, "facebook"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setFacebook(Ljava/lang/String;)V

    .line 342
    const-string v4, "favourite_link"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setHomepage(Ljava/lang/String;)V

    .line 343
    const-string/jumbo v4, "twitter"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setTwitter(Ljava/lang/String;)V

    .line 344
    const-string/jumbo v4, "phone_number"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneNumber(Ljava/lang/String;)V

    .line 345
    invoke-virtual {v0, v3}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneId(I)V

    .line 347
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v4, v0, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->publish(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 348
    return-void
.end method

.method public putPermanentMyInformation(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 351
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "putPermanentMyInformation:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 354
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 355
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    return-void

    .line 359
    :cond_0
    const-string/jumbo v2, "sim_slot_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 360
    .local v2, "slotId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    .line 361
    .local v3, "phoneId":I
    if-eqz v2, :cond_1

    const-string v4, ""

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 362
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 363
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "phoneId= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_1
    new-instance v0, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v0, v3}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    .line 367
    .local v0, "info":Lcom/sec/ims/presence/PresenceInfo;
    const-string v4, "activities"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setActivities(Ljava/lang/String;)V

    .line 368
    const-string v4, "avatar_local_uri"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setAvatarUri(Ljava/lang/String;)V

    .line 369
    const-string v4, "birthday"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setBirthday(Ljava/lang/String;)V

    .line 370
    const-string v4, "cyworld"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setCyworld(Ljava/lang/String;)V

    .line 371
    const-string v4, "display_name"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setDisplayName(Ljava/lang/String;)V

    .line 372
    const-string v4, "email"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setEmail(Ljava/lang/String;)V

    .line 373
    const-string v4, "facebook"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setFacebook(Ljava/lang/String;)V

    .line 374
    const-string v4, "favourite_link"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setHomepage(Ljava/lang/String;)V

    .line 375
    const-string/jumbo v4, "twitter"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setTwitter(Ljava/lang/String;)V

    .line 376
    const-string/jumbo v4, "phone_number"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneNumber(Ljava/lang/String;)V

    .line 378
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->putPermanentPresenceState(Lcom/sec/ims/presence/PresenceInfo;)V

    .line 379
    return-void
.end method

.method public removeContactFromSpecificUserList(Landroid/content/Intent;)V
    .locals 5
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 429
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "removeContactFromSpecificUserList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 432
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 433
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    return-void

    .line 437
    :cond_0
    const/4 v0, 0x0

    .line 439
    .local v0, "listType":Lcom/sec/ims/presence/Constants$ListType;
    const-string v2, "list_type"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 445
    :cond_1
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 446
    goto :goto_0

    .line 461
    :cond_2
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 462
    goto :goto_0

    .line 453
    :cond_3
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 454
    goto :goto_0

    .line 457
    :cond_4
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 458
    goto :goto_0

    .line 441
    :cond_5
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 442
    goto :goto_0

    .line 449
    :cond_6
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 450
    nop

    .line 468
    :goto_0
    const-string v2, "contact_uri"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 470
    .local v2, "uri":Landroid/net/Uri;
    if-eqz v0, :cond_7

    .line 471
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->removeContactFromSpecificList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;)V

    .line 473
    :cond_7
    return-void
.end method

.method public respondToInvitation(Landroid/content/Intent;)V
    .locals 5
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 531
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "respondToInvitation:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 534
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 535
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    return-void

    .line 539
    :cond_0
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 541
    .local v0, "uri":Landroid/net/Uri;
    const/4 v2, 0x0

    .line 542
    .local v2, "response":Lcom/sec/ims/presence/Constants$InvitationResponse;
    const-string/jumbo v3, "response_type"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 552
    :cond_1
    sget-object v2, Lcom/sec/ims/presence/Constants$InvitationResponse;->ACCEPT:Lcom/sec/ims/presence/Constants$InvitationResponse;

    .line 553
    goto :goto_0

    .line 548
    :cond_2
    sget-object v2, Lcom/sec/ims/presence/Constants$InvitationResponse;->IGNORE:Lcom/sec/ims/presence/Constants$InvitationResponse;

    .line 549
    goto :goto_0

    .line 556
    :cond_3
    sget-object v2, Lcom/sec/ims/presence/Constants$InvitationResponse;->REJECT:Lcom/sec/ims/presence/Constants$InvitationResponse;

    .line 557
    goto :goto_0

    .line 544
    :cond_4
    sget-object v2, Lcom/sec/ims/presence/Constants$InvitationResponse;->BLOCK:Lcom/sec/ims/presence/Constants$InvitationResponse;

    .line 545
    nop

    .line 563
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->respondToInvitation(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$InvitationResponse;)V

    .line 564
    return-void
.end method

.method public revoke(Landroid/content/Intent;)V
    .locals 4
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 490
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "revoke:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 493
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 494
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    return-void

    .line 498
    :cond_0
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 500
    .local v0, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->revoke(Lcom/sec/ims/util/ImsUri;)V

    .line 501
    return-void
.end method

.method public subscribeFriend(Landroid/content/Intent;)V
    .locals 10
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 148
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "subscribeFriend:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 151
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 152
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    return-void

    .line 156
    :cond_0
    const-string v2, "contact_uri"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 157
    .local v2, "uri":Landroid/net/Uri;
    nop

    .line 158
    const-string v3, "is_anonymous_fetch"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 160
    .local v3, "isAnonymousFetch":Z
    if-eqz v2, :cond_2

    .line 161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "subscribeFriend: uri = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " isAnonymousFetch = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string/jumbo v4, "sim_slot_id"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 164
    .local v4, "slotId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v5

    .line 165
    .local v5, "phoneId":I
    if-eqz v4, :cond_1

    const-string v6, ""

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 166
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 167
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "phoneId= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    new-instance v6, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v9, 0x0

    invoke-direct {v6, v7, v8, v9, v5}, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;-><init>(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)V

    invoke-virtual {v0, v6, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribe(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;Z)V

    .line 174
    .end local v4    # "slotId":Ljava/lang/String;
    .end local v5    # "phoneId":I
    :cond_2
    return-void
.end method

.method public subscribeFriendList(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 45
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "subscribeFriendList"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 48
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 49
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    return-void

    .line 54
    :cond_0
    const/4 v2, 0x0

    .line 56
    .local v2, "subscribeEventType":Lcom/sec/ims/presence/Constants$SubscribeEventType;
    nop

    .line 57
    const-string/jumbo v3, "subscribe_event_type"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_1

    .line 58
    sget-object v2, Lcom/sec/ims/presence/Constants$SubscribeEventType;->WATCHER_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    goto :goto_0

    .line 59
    :cond_1
    const/4 v4, 0x1

    .line 60
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v4, v3, :cond_2

    .line 61
    sget-object v2, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 64
    :cond_2
    :goto_0
    nop

    .line 65
    const-string v3, "is_anonymous_fetch"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 67
    .local v3, "isAnonymousFetch":Z
    if-eqz v2, :cond_3

    .line 68
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "subscribeFriendList: subscribeEventType = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    invoke-virtual {v2}, Lcom/sec/ims/presence/Constants$SubscribeEventType;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " isAnonymousFetch = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 68
    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;Z)V

    goto :goto_1

    .line 74
    :cond_3
    const-string/jumbo v4, "subscribeFriendList: there is no proper subscribeFriendList check me!"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    :goto_1
    return-void
.end method

.method public subscribeSpecificUser(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 177
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "subscribeSpecificUser:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 180
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 181
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    return-void

    .line 185
    :cond_0
    const/4 v0, 0x0

    .line 186
    .local v0, "listType":Lcom/sec/ims/presence/Constants$ListType;
    const-string v2, "list_type"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 192
    :cond_1
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 193
    goto :goto_0

    .line 208
    :cond_2
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 209
    goto :goto_0

    .line 200
    :cond_3
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 201
    goto :goto_0

    .line 204
    :cond_4
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 205
    goto :goto_0

    .line 188
    :cond_5
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 189
    goto :goto_0

    .line 196
    :cond_6
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 197
    nop

    .line 214
    :goto_0
    const-string v2, "contact_uri"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/Uri;

    .line 216
    .local v2, "uri":Landroid/net/Uri;
    nop

    .line 217
    const-string v3, "is_anonymous_fetch"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 219
    .local v3, "isAnonymousFetch":Z
    if-eqz v0, :cond_7

    .line 220
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v0, v5, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribe(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;Z)V

    .line 222
    :cond_7
    return-void
.end method

.method public subscribeSpecificUserList(Landroid/content/Intent;)V
    .locals 7
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 79
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "subscribeSpecificUserList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 82
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 83
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    return-void

    .line 87
    :cond_0
    const/4 v2, 0x0

    .line 88
    .local v2, "listType":Lcom/sec/ims/presence/Constants$ListType;
    const/4 v3, 0x0

    .line 90
    .local v3, "eventType":Lcom/sec/ims/presence/Constants$SubscribeEventType;
    const-string v4, "list_type"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_6

    if-eq v4, v5, :cond_5

    const/4 v6, 0x2

    if-eq v4, v6, :cond_4

    const/4 v6, 0x3

    if-eq v4, v6, :cond_3

    const/4 v6, 0x4

    if-eq v4, v6, :cond_2

    const/4 v6, 0x5

    if-eq v4, v6, :cond_1

    goto :goto_0

    .line 96
    :cond_1
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 97
    goto :goto_0

    .line 112
    :cond_2
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 113
    goto :goto_0

    .line 104
    :cond_3
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 105
    goto :goto_0

    .line 108
    :cond_4
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 109
    goto :goto_0

    .line 92
    :cond_5
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 93
    goto :goto_0

    .line 100
    :cond_6
    sget-object v2, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 101
    nop

    .line 119
    :goto_0
    nop

    .line 120
    const-string/jumbo v4, "subscribe_event_type"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_7

    .line 121
    sget-object v3, Lcom/sec/ims/presence/Constants$SubscribeEventType;->WATCHER_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    goto :goto_1

    .line 122
    :cond_7
    nop

    .line 123
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v5, v4, :cond_8

    .line 124
    sget-object v3, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 127
    :cond_8
    :goto_1
    nop

    .line 128
    const-string v4, "is_anonymous_fetch"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 130
    .local v4, "isAnonymousFetch":Z
    if-eqz v2, :cond_9

    if-eqz v3, :cond_9

    .line 131
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "subscribeSpecificUserList: listType = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {v2}, Lcom/sec/ims/presence/Constants$ListType;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " subscribeEventType = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-virtual {v3}, Lcom/sec/ims/presence/Constants$SubscribeEventType;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " isAnonymousFetch = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 131
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;Z)V

    goto :goto_2

    .line 141
    :cond_9
    const-string/jumbo v5, "subscribeSpecificUserList: there is no proper listType or eventType. plz check me!"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :goto_2
    return-void
.end method

.method public unblock(Landroid/content/Intent;)V
    .locals 4
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 518
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "unblock:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 521
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 522
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    return-void

    .line 526
    :cond_0
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 527
    .local v0, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->unblock(Lcom/sec/ims/util/ImsUri;)V

    .line 528
    return-void
.end method

.method public unsubscribeFriendList(Landroid/content/Intent;)V
    .locals 4
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 225
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "unsubscribeFriendList:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 228
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 229
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    return-void

    .line 233
    :cond_0
    const/4 v0, 0x0

    .line 235
    .local v0, "eventType":Lcom/sec/ims/presence/Constants$SubscribeEventType;
    nop

    .line 236
    const-string/jumbo v2, "subscribe_event_type"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_1

    .line 237
    sget-object v0, Lcom/sec/ims/presence/Constants$SubscribeEventType;->WATCHER_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    goto :goto_0

    .line 238
    :cond_1
    const/4 v3, 0x1

    .line 239
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    if-ne v3, v2, :cond_2

    .line 240
    sget-object v0, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 243
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->unsubscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 244
    return-void
.end method

.method public unsubscribeSpecificUserList(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 247
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "unsubscribeSpecificUserList"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 250
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 251
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    return-void

    .line 255
    :cond_0
    const/4 v0, 0x0

    .line 256
    .local v0, "listType":Lcom/sec/ims/presence/Constants$ListType;
    const/4 v2, 0x0

    .line 258
    .local v2, "eventType":Lcom/sec/ims/presence/Constants$SubscribeEventType;
    const-string v3, "list_type"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_6

    if-eq v3, v4, :cond_5

    const/4 v5, 0x2

    if-eq v3, v5, :cond_4

    const/4 v5, 0x3

    if-eq v3, v5, :cond_3

    const/4 v5, 0x4

    if-eq v3, v5, :cond_2

    const/4 v5, 0x5

    if-eq v3, v5, :cond_1

    goto :goto_0

    .line 264
    :cond_1
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 265
    goto :goto_0

    .line 280
    :cond_2
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 281
    goto :goto_0

    .line 272
    :cond_3
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 273
    goto :goto_0

    .line 276
    :cond_4
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_POLL_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 277
    goto :goto_0

    .line 260
    :cond_5
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BASIC_SPI_ONLY_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 261
    goto :goto_0

    .line 268
    :cond_6
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 269
    nop

    .line 287
    :goto_0
    nop

    .line 288
    const-string/jumbo v3, "subscribe_event_type"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_7

    .line 289
    sget-object v2, Lcom/sec/ims/presence/Constants$SubscribeEventType;->WATCHER_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    goto :goto_1

    .line 290
    :cond_7
    nop

    .line 291
    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-ne v4, v3, :cond_8

    .line 292
    sget-object v2, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 295
    :cond_8
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v3, v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->unsubscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 296
    return-void
.end method

.method public unsubscribeUser(Landroid/content/Intent;)V
    .locals 6
    .param p1, "data"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 299
    const-string v0, "PresenceTranslation"

    const-string/jumbo v1, "unsubscribeUser:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 302
    .local v1, "extra":Landroid/os/Bundle;
    if-nez v1, :cond_0

    .line 303
    const-string v2, "No extras were passed with the intent."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    return-void

    .line 307
    :cond_0
    const-string/jumbo v2, "sim_slot_id"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 308
    .local v2, "slotId":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    .line 309
    .local v3, "phoneId":I
    if-eqz v2, :cond_1

    const-string v4, ""

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 310
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 311
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "phoneId= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    :cond_1
    const-string v0, "contact_uri"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 315
    .local v0, "uri":Landroid/net/Uri;
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceTranslation;->mPresence:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->unsubscribe(Lcom/sec/ims/util/ImsUri;I)V

    .line 316
    return-void
.end method
