.class public Lcom/sec/internal/ims/csh/CshProvider;
.super Landroid/content/ContentProvider;
.source "CshProvider.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.rcs.cs"

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mCache:Lcom/sec/internal/ims/csh/CshCache;

.field private final session_columns:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 25
    const-class v0, Lcom/sec/internal/ims/csh/CshProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/CshProvider;->LOG_TAG:Ljava/lang/String;

    .line 29
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/csh/CshProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 35
    sget-object v0, Lcom/sec/internal/ims/csh/CshProvider;->sUriMatcher:Landroid/content/UriMatcher;

    const-string v1, "com.samsung.rcs.cs"

    const-string v2, "active_sessions"

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 36
    return-void
.end method

.method public constructor <init>()V
    .locals 10

    .line 24
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 38
    const-string v0, "id"

    const-string/jumbo v1, "state"

    const-string v2, "dir"

    const-string/jumbo v3, "type"

    const-string/jumbo v4, "size"

    const-string/jumbo v5, "path"

    const-string/jumbo v6, "progress"

    const-string/jumbo v7, "res_height"

    const-string/jumbo v8, "res_width"

    const-string v9, "contact"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/CshProvider;->session_columns:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 53
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 58
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public onCreate()Z
    .locals 1

    .line 68
    invoke-static {}, Lcom/sec/internal/ims/csh/CshCache;->getInstance()Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/csh/CshProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    .line 69
    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 75
    sget-object v0, Lcom/sec/internal/ims/csh/CshProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    .line 76
    .local v0, "uriKind":I
    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 77
    new-instance v2, Landroid/database/MatrixCursor;

    iget-object v3, p0, Lcom/sec/internal/ims/csh/CshProvider;->session_columns:[Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 78
    .local v2, "cm":Landroid/database/MatrixCursor;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/csh/CshProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v4}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 79
    iget-object v4, p0, Lcom/sec/internal/ims/csh/CshProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v4

    .line 80
    .local v4, "share":Lcom/sec/internal/ims/csh/IContentShare;
    invoke-interface {v4}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v5

    .line 81
    .local v5, "info":Lcom/sec/internal/ims/csh/CshInfo;
    sget-object v6, Lcom/sec/internal/ims/csh/CshProvider;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/sec/internal/ims/csh/CshInfo;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    const/16 v6, 0xa

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    iget-wide v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 83
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    iget v7, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareState:I

    .line 84
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v6, v8

    const/4 v7, 0x2

    iget v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 85
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x3

    iget v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    .line 86
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x4

    iget-wide v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    .line 87
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    iget-object v7, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 88
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    const/4 v7, 0x6

    iget-wide v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->dataProgress:J

    .line 89
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x7

    iget v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->videoWidth:I

    .line 90
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const/16 v7, 0x8

    iget v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->videoHeight:I

    .line 91
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    const/16 v7, 0x9

    iget-object v8, v5, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 92
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    .line 82
    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 78
    .end local v4    # "share":Lcom/sec/internal/ims/csh/IContentShare;
    .end local v5    # "info":Lcom/sec/internal/ims/csh/CshInfo;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 96
    .end local v3    # "i":I
    :cond_0
    return-object v2

    .line 99
    .end local v2    # "cm":Landroid/database/MatrixCursor;
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 105
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
