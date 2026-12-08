.class public Lcom/sec/internal/ims/presence/PresenceProvider;
.super Landroid/content/ContentProvider;
.source "PresenceProvider.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "PresenceProvider"

.field static final N_LOOKUP_URI_ID:I = 0x3

.field static final OPTIONS_PATTERN:Ljava/util/regex/Pattern;

.field static final OWN_INFO:I = 0x1

.field public static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.rcs.presence"

.field static final RCS_STATE:I = 0x2

.field public static final SERVICE_PROJECTION:[Ljava/lang/String;

.field private static sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mService:Lcom/sec/ims/presence/IPresenceService;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 48
    const-string v0, "\\?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->OPTIONS_PATTERN:Ljava/util/regex/Pattern;

    .line 54
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 55
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.rcs.presence"

    const-string/jumbo v2, "own"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 56
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v2, "rcs_state"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v2, "lookup/*/#"

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 63
    const-string v4, "display_name"

    const-string v5, "mood_text"

    const-string v6, "homepage"

    const-string v7, "email"

    const-string v8, "birthday"

    const-string v9, "facebook"

    const-string/jumbo v10, "twitter"

    const-string v11, "cyworld"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->SERVICE_PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 50
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mContext:Landroid/content/Context;

    .line 51
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mService:Lcom/sec/ims/presence/IPresenceService;

    return-void
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/presence/PresenceProvider;Lcom/sec/ims/presence/IPresenceService;)Lcom/sec/ims/presence/IPresenceService;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceProvider;
    .param p1, "x1"    # Lcom/sec/ims/presence/IPresenceService;

    .line 38
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mService:Lcom/sec/ims/presence/IPresenceService;

    return-object p1
.end method

.method private serveContactPresenceInfo(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 5
    .param p1, "contactId"    # Ljava/lang/String;

    .line 175
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceProvider;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 176
    .local v0, "mc":Landroid/database/MatrixCursor;
    const/4 v1, 0x0

    .line 179
    .local v1, "info":Lcom/sec/ims/presence/PresenceInfo;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mService:Lcom/sec/ims/presence/IPresenceService;

    invoke-interface {v2, p1}, Lcom/sec/ims/presence/IPresenceService;->getPresenceInfoByContactId(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 182
    goto :goto_0

    .line 180
    :catch_0
    move-exception v2

    .line 181
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 183
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    if-nez v1, :cond_0

    .line 184
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "serveContactPresenceInfo: not found - contactId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceProvider"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    return-object v0

    .line 188
    :cond_0
    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 189
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getMoodText()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    .line 190
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getHomepage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getEmail()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x4

    .line 191
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getBirthday()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x5

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getFacebook()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x6

    .line 192
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getTwitter()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x7

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getCyworld()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 188
    invoke-virtual {v0, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 195
    return-object v0
.end method

.method private serveOwnPresenceInfo()Landroid/database/Cursor;
    .locals 5

    .line 151
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceProvider;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 153
    .local v0, "mc":Landroid/database/MatrixCursor;
    const/4 v1, 0x0

    .line 155
    .local v1, "info":Lcom/sec/ims/presence/PresenceInfo;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mService:Lcom/sec/ims/presence/IPresenceService;

    invoke-interface {v2}, Lcom/sec/ims/presence/IPresenceService;->getOwnPresenceInfo()Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 158
    goto :goto_0

    .line 156
    :catch_0
    move-exception v2

    .line 157
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 159
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    if-nez v1, :cond_0

    .line 160
    const-string v2, "PresenceProvider"

    const-string v3, "FATAL: serveOwnPresenceInfo: not found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    return-object v0

    .line 164
    :cond_0
    const/16 v2, 0x8

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 165
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getMoodText()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    .line 166
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getHomepage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getEmail()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x4

    .line 167
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getBirthday()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x5

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getFacebook()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x6

    .line 168
    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getTwitter()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x7

    invoke-virtual {v1}, Lcom/sec/ims/presence/PresenceInfo;->getCyworld()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 164
    invoke-virtual {v0, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 171
    return-object v0
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 212
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 213
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 212
    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;

    .line 200
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 201
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 200
    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 206
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 207
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 206
    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate()Z
    .locals 5

    .line 72
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mContext:Landroid/content/Context;

    .line 75
    const-string v0, "PresenceProvider"

    const-string v1, "Connecting to SocialPresenceService."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 77
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.imsservice"

    const-string v2, "com.sec.internal.ims.imsservice.PresenceService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 80
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/sec/internal/ims/presence/PresenceProvider$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/presence/PresenceProvider$1;-><init>(Lcom/sec/internal/ims/presence/PresenceProvider;)V

    sget-object v3, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    const/4 v4, 0x1

    invoke-static {v1, v0, v2, v4, v3}, Lcom/sec/ims/extensions/ContextExt;->bindServiceAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    .line 97
    const/4 v1, 0x0

    return v1
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "query(Uri, String[], String, String[], String) - uri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", selection: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", args: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 103
    const-string v1, "PresenceProvider"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider;->mService:Lcom/sec/ims/presence/IPresenceService;

    if-nez v0, :cond_0

    .line 109
    const-string/jumbo v0, "query: PresenceService not connected. Returning empty response."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceProvider;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object v0

    .line 114
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceProvider;->OPTIONS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v0

    .line 116
    .local v0, "split":[Ljava/lang/String;
    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 118
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    .line 121
    .local v2, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    .line 123
    .local v3, "lookupId":Ljava/lang/String;
    array-length v4, v0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v4, v5, :cond_1

    aget-object v4, v0, v6

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 124
    .local v4, "extraString":Ljava/lang/String;
    :goto_0
    if-eqz v4, :cond_2

    .line 125
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "extra parameter = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    :cond_2
    const/4 v5, 0x0

    .line 130
    .local v5, "c":Landroid/database/Cursor;
    sget-object v7, Lcom/sec/internal/ims/presence/PresenceProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v7, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v7

    if-eq v7, v6, :cond_4

    const/4 v8, 0x3

    if-eq v7, v8, :cond_3

    .line 142
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UNDEFINED CATEGORY! | Operation for uri: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 136
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v6

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 139
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/presence/PresenceProvider;->serveContactPresenceInfo(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 140
    goto :goto_1

    .line 132
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceProvider;->serveOwnPresenceInfo()Landroid/database/Cursor;

    move-result-object v5

    .line 133
    nop

    .line 146
    :goto_1
    return-object v5
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 218
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 219
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 218
    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
