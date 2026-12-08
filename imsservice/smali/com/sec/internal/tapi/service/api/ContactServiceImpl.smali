.class public Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
.super Lcom/gsma/services/rcs/contact/IContactService$Stub;
.source "ContactServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

.field private mContext:Landroid/content/Context;

.field private presenceModule:Lcom/sec/internal/ims/presence/PresenceModule;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 339
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 50
    const-class v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 74
    invoke-direct {p0}, Lcom/gsma/services/rcs/contact/IContactService$Stub;-><init>()V

    .line 55
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    .line 60
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->presenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 65
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    .line 75
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule;

    iput-object v1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->presenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 77
    nop

    .line 78
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    const-string/jumbo v2, "options"

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getBinder(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Binder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    .line 80
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    .line 81
    return-void
.end method

.method private getCursor(Lcom/gsma/services/rcs/contact/ContactId;)Landroid/database/Cursor;
    .locals 7
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;

    .line 461
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://com.gsma.services.rcs.provider.blockedcontact/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 462
    .local v0, "uri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 463
    .local v1, "cursor":Landroid/database/Cursor;
    sget-object v2, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCursor:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    return-object v1
.end method

.method private getRcsContacts(Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;)Ljava/util/List;
    .locals 9
    .param p1, "filterContactInfo"    # Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/RcsContact;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 166
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "List<RcsContact> getRcsContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 169
    .local v0, "rcsContacts":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/RcsContact;>;"
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getContactIds()Ljava/util/Set;

    move-result-object v1

    .line 170
    .local v1, "contacts":Ljava/util/Set;, "Ljava/util/Set<Lcom/gsma/services/rcs/contact/ContactId;>;"
    if-nez v1, :cond_0

    .line 171
    const/4 v2, 0x0

    return-object v2

    .line 173
    :cond_0
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/contact/ContactId;

    .line 174
    .local v3, "contactid":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-virtual {p0, v3}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getContactInfo(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/sec/internal/tapi/service/utils/ContactInfo;

    move-result-object v4

    .line 175
    .local v4, "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    if-eqz v4, :cond_1

    .line 176
    invoke-interface {p1, v4}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;->inScope(Lcom/sec/internal/tapi/service/utils/ContactInfo;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 177
    invoke-virtual {v4}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getRcsContact(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/gsma/services/rcs/contact/RcsContact;

    move-result-object v5

    .line 178
    .local v5, "contact2add":Lcom/gsma/services/rcs/contact/RcsContact;
    if-eqz v5, :cond_1

    .line 179
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    sget-object v6, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "rcsContacts = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .end local v3    # "contactid":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v4    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v5    # "contact2add":Lcom/gsma/services/rcs/contact/RcsContact;
    :cond_1
    goto :goto_0

    .line 185
    :cond_2
    return-object v0
.end method


# virtual methods
.method public blockContact(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 7
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    if-eqz p1, :cond_3

    .line 325
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Block contact:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :try_start_0
    sget-object v0, Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;->BLOCKED:Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->setBlockingState(Lcom/gsma/services/rcs/contact/ContactId;Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;)Lcom/sec/internal/tapi/service/utils/ContactInfo;

    move-result-object v0

    .line 328
    .local v0, "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->getInstance(Landroid/content/Context;)Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;

    move-result-object v1

    .line 329
    .local v1, "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    if-eqz v1, :cond_2

    .line 330
    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 331
    if-eqz v2, :cond_1

    .line 332
    :try_start_1
    sget-object v4, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Block contact cursor:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_0

    .line 334
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->insertBlockContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;Z)J

    goto :goto_0

    .line 336
    :cond_0
    invoke-virtual {v1, v0}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->updateBlockContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 330
    :catchall_0
    move-exception v3

    .end local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 339
    .restart local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .restart local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    throw v4

    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 343
    .end local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    goto :goto_1

    .line 341
    :catch_0
    move-exception v0

    .line 342
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 344
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void

    .line 322
    :cond_3
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "contact is null!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBlockTime(Lcom/gsma/services/rcs/contact/ContactId;)J
    .locals 5
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;

    .line 488
    const-wide/16 v0, -0x1

    .line 489
    .local v0, "rcsStatusTimestamp":J
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getCursor(Lcom/gsma/services/rcs/contact/ContactId;)Landroid/database/Cursor;

    move-result-object v2

    .line 490
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->isBlock(Lcom/gsma/services/rcs/contact/ContactId;)Z

    move-result v4

    if-ne v3, v4, :cond_0

    .line 491
    if-eqz v2, :cond_1

    .line 492
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 493
    const-string v3, "key_blocking_timestamp"

    .line 494
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 493
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v3

    goto :goto_0

    .line 498
    :cond_0
    const-wide/16 v0, -0x1

    .line 500
    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 501
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    sget-object v2, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isblocked:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->isBlock(Lcom/gsma/services/rcs/contact/ContactId;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "getBlockingTimestamp:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 501
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    return-wide v0

    .line 489
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "rcsStatusTimestamp":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 500
    .restart local v0    # "rcsStatusTimestamp":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v4

    if-eqz v2, :cond_3

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v4
.end method

.method public getContactIds()Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ">;"
        }
    .end annotation

    .line 189
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getContactIds"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 192
    .local v0, "rcsNumbers":Ljava/util/Set;, "Ljava/util/Set<Lcom/gsma/services/rcs/contact/ContactId;>;"
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    .line 193
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->getAllCapabilities(I)[Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 194
    .local v1, "capabilitiesArray":[Lcom/sec/ims/options/Capabilities;
    if-nez v1, :cond_0

    .line 195
    sget-object v2, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "capabilitiesArray = null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    const/4 v2, 0x0

    return-object v2

    .line 200
    :cond_0
    const/4 v3, 0x0

    .line 201
    .local v3, "phoneNum":Ljava/lang/String;
    array-length v4, v1

    :goto_0
    if-ge v2, v4, :cond_2

    aget-object v5, v1, v2

    .line 202
    .local v5, "capabilities":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v3, v6

    .line 203
    if-nez v3, :cond_1

    .line 204
    goto :goto_1

    .line 206
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/gsma/services/rcs/contact/ContactUtil;->getInstance(Landroid/content/Context;)Lcom/gsma/services/rcs/contact/ContactUtil;

    move-result-object v6

    invoke-virtual {v6, v3}, Lcom/gsma/services/rcs/contact/ContactUtil;->formatContact(Ljava/lang/String;)Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v6

    .line 207
    .local v6, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    sget-object v7, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getContactIds contact = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 201
    .end local v5    # "capabilities":Lcom/sec/ims/options/Capabilities;
    .end local v6    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 212
    .end local v1    # "capabilitiesArray":[Lcom/sec/ims/options/Capabilities;
    .end local v3    # "phoneNum":Ljava/lang/String;
    :cond_2
    goto :goto_2

    .line 210
    :catch_0
    move-exception v1

    .line 211
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 213
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_2
    return-object v0
.end method

.method public getContactInfo(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .locals 2
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 395
    new-instance v0, Lcom/sec/internal/tapi/service/utils/ContactInfo;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/utils/ContactInfo;-><init>()V

    .line 396
    .local v0, "newInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    invoke-virtual {v0, p1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setContact(Lcom/gsma/services/rcs/contact/ContactId;)V

    .line 398
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->setContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 401
    goto :goto_0

    .line 399
    :catch_0
    move-exception v1

    .line 400
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 402
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-object v0
.end method

.method public getRcsContact(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/gsma/services/rcs/contact/RcsContact;
    .locals 13
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 119
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 122
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRcsContact ContactId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    const/4 v0, 0x0

    .line 124
    .local v0, "capApi":Lcom/gsma/services/rcs/capability/Capabilities;
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getContactInfo(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/sec/internal/tapi/service/utils/ContactInfo;

    move-result-object v1

    .line 125
    .local v1, "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    sget-object v2, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRcsContact contactInfo = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    const/4 v2, 0x0

    .line 128
    .local v2, "registered":Z
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getRegistrationState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    move v2, v4

    .line 130
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->isBlock(Lcom/gsma/services/rcs/contact/ContactId;)Z

    move-result v3

    .line 131
    .local v3, "blocked":Z
    if-eqz v2, :cond_2

    .line 132
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getCapabilities()Lcom/gsma/services/rcs/capability/Capabilities;

    move-result-object v0

    .line 134
    :cond_2
    sget-object v4, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "contactInfo.getContact() = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", registered = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", capApi = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", DisplayName"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 134
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    new-instance v4, Lcom/gsma/services/rcs/contact/RcsContact;

    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v6

    .line 139
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v9

    .line 140
    invoke-virtual {v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getBlockTime(Lcom/gsma/services/rcs/contact/ContactId;)J

    move-result-wide v10

    move-object v5, v4

    move v7, v2

    move-object v8, v0

    move v12, v3

    invoke-direct/range {v5 .. v12}, Lcom/gsma/services/rcs/contact/RcsContact;-><init>(Lcom/gsma/services/rcs/contact/ContactId;ZLcom/gsma/services/rcs/capability/Capabilities;Ljava/lang/String;JZ)V

    .line 141
    .local v4, "rcsContactInf":Lcom/gsma/services/rcs/contact/RcsContact;
    return-object v4

    .line 120
    .end local v0    # "capApi":Lcom/gsma/services/rcs/capability/Capabilities;
    .end local v1    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v2    # "registered":Z
    .end local v3    # "blocked":Z
    .end local v4    # "rcsContactInf":Lcom/gsma/services/rcs/contact/RcsContact;
    :cond_3
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRcsContacts()Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/RcsContact;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 224
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getRcsContacts"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    .line 226
    .local v2, "rcsContactList":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/RcsContact;>;"
    new-instance v0, Lcom/sec/internal/tapi/service/utils/ContactInfo;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/utils/ContactInfo;-><init>()V

    move-object v3, v0

    .line 228
    .local v3, "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    .line 229
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->getAllCapabilities(I)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 230
    .local v0, "capabilitiesArray":[Lcom/sec/ims/options/Capabilities;
    if-nez v0, :cond_0

    .line 231
    const/4 v4, 0x0

    return-object v4

    .line 234
    :cond_0
    const/4 v5, 0x0

    .line 235
    .local v5, "phoneNum":Ljava/lang/String;
    array-length v6, v0

    move-object v7, v5

    move v5, v4

    .end local v5    # "phoneNum":Ljava/lang/String;
    .local v7, "phoneNum":Ljava/lang/String;
    :goto_0
    if-ge v5, v6, :cond_6

    aget-object v8, v0, v5

    .line 236
    .local v8, "capabilities":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v7, v9

    .line 237
    if-eqz v7, :cond_5

    .line 238
    new-instance v9, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v9, v7}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 239
    .local v9, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    sget-object v10, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getContactIds contact = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    invoke-virtual {v3, v10, v11}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatusTimestamp(J)V

    .line 241
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsDisplayName(Ljava/lang/String;)V

    .line 242
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v10

    const/4 v11, 0x2

    const/4 v12, 0x1

    if-eqz v10, :cond_1

    move v10, v11

    goto :goto_1

    .line 243
    :cond_1
    move v10, v12

    .line 242
    :goto_1
    invoke-virtual {v3, v10}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatus(I)V

    .line 244
    nop

    .line 245
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v10

    if-eqz v10, :cond_2

    .line 246
    move v11, v12

    goto :goto_2

    .line 247
    :cond_2
    nop

    .line 245
    :goto_2
    invoke-virtual {v3, v11}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRegistrationState(I)V

    .line 249
    invoke-virtual {v3, v9}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setContact(Lcom/gsma/services/rcs/contact/ContactId;)V

    .line 251
    nop

    .line 252
    invoke-static {v8}, Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;->transferCapabilities(Lcom/sec/ims/options/Capabilities;)Lcom/gsma/services/rcs/capability/Capabilities;

    move-result-object v10

    .line 251
    invoke-virtual {v3, v10}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setCapabilities(Lcom/gsma/services/rcs/capability/Capabilities;)V

    .line 254
    new-instance v10, Lcom/gsma/services/rcs/contact/RcsContact;

    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v14

    .line 255
    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getRegistrationState()I

    move-result v11

    if-ne v11, v12, :cond_3

    .line 256
    move v15, v12

    goto :goto_3

    .line 257
    :cond_3
    move v15, v4

    :goto_3
    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getCapabilities()Lcom/gsma/services/rcs/capability/Capabilities;

    move-result-object v16

    .line 258
    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v17

    .line 259
    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v11

    invoke-virtual {v1, v11}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getBlockTime(Lcom/gsma/services/rcs/contact/ContactId;)J

    move-result-wide v18

    .line 260
    invoke-virtual {v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v11

    invoke-virtual {v1, v11}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->isBlock(Lcom/gsma/services/rcs/contact/ContactId;)Z

    move-result v11

    if-eqz v11, :cond_4

    move/from16 v20, v12

    goto :goto_4

    :cond_4
    move/from16 v20, v4

    :goto_4
    move-object v13, v10

    invoke-direct/range {v13 .. v20}, Lcom/gsma/services/rcs/contact/RcsContact;-><init>(Lcom/gsma/services/rcs/contact/ContactId;ZLcom/gsma/services/rcs/capability/Capabilities;Ljava/lang/String;JZ)V

    .line 254
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    .end local v8    # "capabilities":Lcom/sec/ims/options/Capabilities;
    .end local v9    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 265
    .end local v0    # "capabilitiesArray":[Lcom/sec/ims/options/Capabilities;
    .end local v7    # "phoneNum":Ljava/lang/String;
    :cond_6
    goto :goto_5

    .line 263
    :catch_0
    move-exception v0

    .line 264
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 266
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_5
    return-object v2
.end method

.method public getRcsContactsOnline()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/RcsContact;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 277
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getRcsContactsOnline"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    new-instance v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl$1;-><init>(Lcom/sec/internal/tapi/service/api/ContactServiceImpl;)V

    invoke-direct {p0, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getRcsContacts(Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getRcsContactsSupporting(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .param p1, "serviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/RcsContact;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 298
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getRcsContactsSupporting"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    new-instance v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl$2;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl$2;-><init>(Lcom/sec/internal/tapi/service/api/ContactServiceImpl;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getRcsContacts(Lcom/sec/internal/tapi/service/api/ContactServiceImpl$FilterContactInfo;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isBlock(Lcom/gsma/services/rcs/contact/ContactId;)Z
    .locals 6
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;

    .line 468
    const-string v0, ""

    .line 469
    .local v0, "blocked":Ljava/lang/String;
    const/4 v1, 0x0

    .line 470
    .local v1, "mIsBlocked":Z
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->getCursor(Lcom/gsma/services/rcs/contact/ContactId;)Landroid/database/Cursor;

    move-result-object v2

    .line 471
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 472
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 473
    const-string v3, "key_blocked"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .line 476
    :cond_0
    const-string v3, "BLOCKED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 477
    const/4 v1, 0x1

    goto :goto_0

    .line 479
    :cond_1
    const/4 v1, 0x0

    .line 481
    :goto_0
    sget-object v3, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "string blocked: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "count ==1 mIsBlocked: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 482
    if-eqz v2, :cond_2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 483
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return v1

    .line 470
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "blocked":Ljava/lang/String;
    .end local v1    # "mIsBlocked":Z
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 482
    .restart local v0    # "blocked":Ljava/lang/String;
    .restart local v1    # "mIsBlocked":Z
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v4

    if-eqz v2, :cond_3

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v4
.end method

.method public setBlockingState(Lcom/gsma/services/rcs/contact/ContactId;Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;)Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .locals 3
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .param p2, "state"    # Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 378
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setBlockingState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    new-instance v0, Lcom/sec/internal/tapi/service/utils/ContactInfo;

    invoke-direct {v0}, Lcom/sec/internal/tapi/service/utils/ContactInfo;-><init>()V

    .line 381
    .local v0, "newInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    invoke-virtual {v0, p2}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setBlockingState(Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;)V

    .line 382
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setBlockingTimestamp(J)V

    .line 383
    invoke-virtual {v0, p1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setContact(Lcom/gsma/services/rcs/contact/ContactId;)V

    .line 385
    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->setContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;)V

    .line 386
    return-object v0
.end method

.method public setContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;)V
    .locals 8
    .param p1, "infos"    # Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 410
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatus(I)V

    .line 411
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRegistrationState(I)V

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatusTimestamp(J)V

    .line 414
    const/4 v0, 0x0

    .line 415
    .local v0, "capabilitiesfull":Lcom/sec/ims/options/Capabilities;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getContact()Lcom/gsma/services/rcs/contact/ContactId;

    move-result-object v2

    invoke-virtual {v2}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 417
    .local v1, "telUri":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    .line 420
    .local v2, "phoneId":I
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->capabilityDiscoveryService:Lcom/sec/internal/ims/options/CapabilityDiscoveryService;

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    sget-object v5, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    .line 421
    invoke-virtual {v5}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v5

    .line 420
    invoke-virtual {v3, v4, v5, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryService;->getCapabilities(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/ims/options/Capabilities;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    .line 425
    nop

    .line 426
    if-eqz v0, :cond_5

    .line 427
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatusTimestamp(J)V

    .line 428
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsDisplayName(Ljava/lang/String;)V

    .line 429
    nop

    .line 430
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    .line 429
    :goto_0
    invoke-virtual {p1, v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRcsStatus(I)V

    .line 431
    nop

    .line 432
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    move v4, v5

    goto :goto_1

    .line 433
    :cond_1
    nop

    .line 431
    :goto_1
    invoke-virtual {p1, v4}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setRegistrationState(I)V

    .line 434
    sget-object v3, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "RcsStatus:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getRcsStatus()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "State:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->getRegistrationState()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 434
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;->transferCapabilities(Lcom/sec/ims/options/Capabilities;)Lcom/gsma/services/rcs/capability/Capabilities;

    move-result-object v3

    .line 441
    .local v3, "capabilities":Lcom/gsma/services/rcs/capability/Capabilities;
    if-eqz v3, :cond_2

    .line 442
    invoke-virtual {p1, v3}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setCapabilities(Lcom/gsma/services/rcs/capability/Capabilities;)V

    .line 444
    :cond_2
    const/4 v4, 0x0

    .line 445
    .local v4, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->presenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-eqz v5, :cond_3

    .line 446
    invoke-virtual {v5, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfoByContactId(Ljava/lang/String;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v4

    .line 447
    if-nez v4, :cond_3

    .line 448
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->presenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v4

    .line 452
    :cond_3
    if-eqz v4, :cond_4

    .line 453
    sget-object v5, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "presenceInfo.getContactId() = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/ims/presence/PresenceInfo;->getContactId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", presenceInfo.getDisplayName() = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {v4}, Lcom/sec/ims/presence/PresenceInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 453
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-virtual {p1, v4}, Lcom/sec/internal/tapi/service/utils/ContactInfo;->setPresenceInfo(Lcom/sec/ims/presence/PresenceInfo;)V

    .line 458
    :cond_4
    return-void

    .line 437
    .end local v3    # "capabilities":Lcom/gsma/services/rcs/capability/Capabilities;
    .end local v4    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    :cond_5
    return-void

    .line 422
    :catch_0
    move-exception v3

    .line 423
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 424
    return-void
.end method

.method public unblockContact(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 7
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 350
    if-eqz p1, :cond_3

    .line 354
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unblockContact contact"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    :try_start_0
    sget-object v0, Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;->NOT_BLOCKED:Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->setBlockingState(Lcom/gsma/services/rcs/contact/ContactId;Lcom/sec/internal/tapi/service/utils/ContactInfo$BlockingState;)Lcom/sec/internal/tapi/service/utils/ContactInfo;

    move-result-object v0

    .line 357
    .local v0, "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->getInstance(Landroid/content/Context;)Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;

    move-result-object v1

    .line 358
    .local v1, "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    if-eqz v1, :cond_2

    .line 359
    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 360
    if-eqz v2, :cond_1

    .line 361
    :try_start_1
    sget-object v4, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "unBlock contact cursor:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_0

    .line 363
    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->insertBlockContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;Z)J

    goto :goto_0

    .line 365
    :cond_0
    invoke-virtual {v1, v0}, Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;->updateBlockContactInfo(Lcom/sec/internal/tapi/service/utils/ContactInfo;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 359
    :catchall_0
    move-exception v3

    .end local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 368
    .restart local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .restart local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    throw v4

    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    invoke-static {v3, v2}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0

    .line 372
    .end local v0    # "contactInfo":Lcom/sec/internal/tapi/service/utils/ContactInfo;
    .end local v1    # "persist":Lcom/sec/internal/tapi/service/provider/BlockContactPersisit;
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    goto :goto_1

    .line 370
    :catch_0
    move-exception v0

    .line 371
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 373
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void

    .line 351
    :cond_3
    sget-object v0, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "contact is null!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-direct {v0, v1}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
