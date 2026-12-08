.class public Lcom/sec/internal/ims/scab/CABContentProvider;
.super Landroid/content/ContentProvider;
.source "CABContentProvider.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.jansky.cab.provider"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 24
    const-class v0, Lcom/sec/internal/ims/scab/CABContentProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    .line 27
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 30
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.jansky.cab.provider"

    const-string v2, "config/status"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 31
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "config/enable"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 32
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "config/disable"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 35
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "crcontacts/#"

    const/16 v3, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 36
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "crcontacts/pending_add"

    const/16 v3, 0x16

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 38
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "crcontacts/pending_delete"

    const/16 v3, 0x17

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 40
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "crcontacts/pending_update"

    const/16 v3, 0x18

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 43
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "bsrequests/pending"

    const/16 v3, 0xc

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 46
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "bscontacts/contacts"

    const/16 v3, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 48
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "emails/contact_emails"

    const/16 v3, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 50
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "emails/#/contact_emails"

    const/16 v3, 0x66

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 52
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "emails/#/notify_emails"

    const/16 v3, 0x65

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 55
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/contact_phones"

    const/16 v3, 0x6e

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/#/notify_phones"

    const/16 v3, 0x6f

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 59
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/#/contact_phones"

    const/16 v3, 0x70

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 62
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/contact_organs"

    const/16 v3, 0x82

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 64
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/#/notify_organs"

    const/16 v3, 0x83

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 66
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "phones/#/contact_organs"

    const/16 v3, 0x84

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 68
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 72
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    const/4 v0, 0x0

    .line 75
    .local v0, "updatedrows":I
    sget-object v1, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Buffer DB is read-only."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "arg0"    # Landroid/net/Uri;

    .line 82
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "cv"    # Landroid/content/ContentValues;

    .line 87
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Buffer DB is read-only."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 2

    .line 95
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {p0}, Lcom/sec/internal/ims/scab/CABContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->load()V

    .line 98
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 104
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    const/4 v0, 0x0

    .line 106
    .local v0, "cs":Landroid/database/Cursor;
    sget-object v1, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    if-eqz v1, :cond_2

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    const/16 v2, 0xc

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    packed-switch v1, :pswitch_data_4

    goto/16 :goto_0

    .line 180
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactOrgansWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 182
    goto/16 :goto_0

    .line 176
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v3, p3

    move-object v4, p4

    move-object v5, p2

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactOrgansByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 178
    goto/16 :goto_0

    .line 172
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactOrgans([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 174
    goto/16 :goto_0

    .line 167
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    .line 168
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 167
    invoke-virtual {v1, v2, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactAddressesWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 169
    goto/16 :goto_0

    .line 163
    :pswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v3, p3

    move-object v4, p4

    move-object v5, p2

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactAddressesByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 165
    goto/16 :goto_0

    .line 159
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactAddresses([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 161
    goto/16 :goto_0

    .line 154
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactPhonesWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 156
    goto/16 :goto_0

    .line 150
    :pswitch_7
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v3, p3

    move-object v4, p4

    move-object v5, p2

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactPhonesByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 152
    goto/16 :goto_0

    .line 146
    :pswitch_8
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactPhones([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 148
    goto :goto_0

    .line 141
    :pswitch_9
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactEmailsWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 143
    goto :goto_0

    .line 137
    :pswitch_a
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v3, p3

    move-object v4, p4

    move-object v5, p2

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactEmailsByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 139
    goto :goto_0

    .line 133
    :pswitch_b
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactEmails([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 135
    goto :goto_0

    .line 119
    :pswitch_c
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerUpdatePendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 120
    goto :goto_0

    .line 116
    :pswitch_d
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerDeletePendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 117
    goto :goto_0

    .line 113
    :pswitch_e
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerAddPendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 114
    goto :goto_0

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v2, v3, [Ljava/lang/String;

    .line 125
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 123
    const-string v3, "complete =?"

    invoke-virtual {v1, p2, v3, v2, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 126
    goto :goto_0

    .line 128
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 130
    goto :goto_0

    .line 109
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryCabStatus([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 110
    nop

    .line 187
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x64
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x6e
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x78
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x82
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 192
    sget-object v0, Lcom/sec/internal/ims/scab/CABContentProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    const/4 v0, 0x0

    .line 194
    .local v0, "rowsUpdated":I
    sget-object v1, Lcom/sec/internal/ims/scab/CABContentProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    const-string v2, "enabled"

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    goto :goto_2

    .line 206
    :cond_0
    if-eqz p2, :cond_1

    .line 207
    invoke-virtual {p2}, Landroid/content/ContentValues;->clear()V

    goto :goto_0

    .line 209
    :cond_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object p2, v1

    .line 211
    :goto_0
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 212
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateCabStatus(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 213
    goto :goto_2

    .line 196
    :cond_2
    if-eqz p2, :cond_3

    .line 197
    invoke-virtual {p2}, Landroid/content/ContentValues;->clear()V

    goto :goto_1

    .line 199
    :cond_3
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object p2, v1

    .line 201
    :goto_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 202
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABContentProvider;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, p2, p3, p4}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateCabStatus(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 203
    nop

    .line 217
    :goto_2
    return v0
.end method
