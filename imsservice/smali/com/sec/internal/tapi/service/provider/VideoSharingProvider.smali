.class public Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;
.super Landroid/content/ContentProvider;
.source "VideoSharingProvider.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final RCSAPI:I = 0x1

.field private static final RCSAPI_ID:I = 0x2

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mCache:Lcom/sec/internal/ims/csh/CshCache;

.field private final session_columns:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 36
    const-class v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    .line 39
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 41
    sget-object v0, Lcom/gsma/services/rcs/sharing/video/VideoSharingLog;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->AUTHORITY:Ljava/lang/String;

    .line 47
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->AUTHORITY:Ljava/lang/String;

    const-string/jumbo v2, "videoshare"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 48
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->AUTHORITY:Ljava/lang/String;

    const-string/jumbo v2, "videoshare/#"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 12

    .line 35
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 51
    const-string v0, "_id"

    const-string/jumbo v1, "sharing_id"

    const-string v2, "contact"

    const-string v3, "direction"

    const-string/jumbo v4, "timestamp"

    const-string/jumbo v5, "state"

    const-string/jumbo v6, "reason_code"

    const-string v7, "duration"

    const-string/jumbo v8, "video_encoding"

    const-string/jumbo v9, "width"

    const-string v10, "height"

    const-string/jumbo v11, "orientation"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->session_columns:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 68
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 73
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public onCreate()Z
    .locals 2

    .line 78
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "VshProvider : onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {}, Lcom/sec/internal/ims/csh/CshCache;->getInstance()Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 15
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 86
    move-object v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "VshProvider : query()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->sUriMatcher:Landroid/content/UriMatcher;

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v3

    .line 88
    .local v3, "uriKind":I
    new-instance v0, Landroid/database/MatrixCursor;

    iget-object v4, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->session_columns:[Ljava/lang/String;

    invoke-direct {v0, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v4, v0

    .line 89
    .local v4, "cm":Landroid/database/MatrixCursor;
    const/4 v5, 0x0

    .line 90
    .local v5, "rowId":I
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mCache.getSize() = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v7}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const-string/jumbo v6, "vshSession = "

    const-string/jumbo v7, "vsh_tapi"

    const/4 v0, 0x1

    if-eq v3, v0, :cond_4

    const/4 v8, 0x2

    if-eq v3, v8, :cond_0

    goto/16 :goto_a

    .line 125
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    .line 126
    .local v8, "shareid":Ljava/lang/String;
    const/4 v0, 0x0

    move v9, v0

    .local v9, "i":I
    :goto_0
    iget-object v0, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v0

    if-ge v9, v0, :cond_3

    .line 127
    iget-object v0, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v10

    .line 128
    .local v10, "share":Lcom/sec/internal/ims/csh/IContentShare;
    invoke-interface {v10}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v11

    .line 129
    .local v11, "info":Lcom/sec/internal/ims/csh/CshInfo;
    if-eqz v8, :cond_2

    if-nez v11, :cond_1

    .line 130
    goto/16 :goto_4

    .line 133
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 134
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getBinder(Ljava/lang/String;)Landroid/os/Binder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    iget-wide v12, v11, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 135
    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->getVideoSharingByID(Ljava/lang/String;)Lcom/sec/internal/tapi/service/api/VideoSharingImpl;

    move-result-object v12

    .line 136
    .local v12, "vshSession":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iget-wide v13, v11, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 138
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v11}, Lcom/sec/internal/ims/csh/CshInfo;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    :try_start_0
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0
    :try_end_0
    .catch Lcom/sec/internal/tapi/service/api/ServerApiException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2

    add-int/lit8 v6, v5, 0x1

    .line 141
    .end local v5    # "rowId":I
    .local v6, "rowId":I
    :try_start_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget-wide v13, v11, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 142
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget-object v5, v11, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 144
    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    .line 143
    invoke-static {v5}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 145
    invoke-virtual {v12}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getDirection()Lcom/gsma/services/rcs/RcsService$Direction;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 146
    invoke-virtual {v12}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getTimeStamp()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 147
    invoke-virtual {v12}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getState()Lcom/gsma/services/rcs/sharing/video/VideoSharing$State;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 148
    invoke-virtual {v12}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getVideoEncoding()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget v5, v11, Lcom/sec/internal/ims/csh/CshInfo;->videoWidth:I

    .line 149
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget v5, v11, Lcom/sec/internal/ims/csh/CshInfo;->videoHeight:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 150
    invoke-virtual {v12}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getOrientation()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;
    :try_end_1
    .catch Lcom/sec/internal/tapi/service/api/ServerApiException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 153
    :catch_0
    move-exception v0

    goto :goto_1

    .line 151
    :catch_1
    move-exception v0

    goto :goto_2

    .line 153
    .end local v6    # "rowId":I
    .restart local v5    # "rowId":I
    :catch_2
    move-exception v0

    move v6, v5

    .line 154
    .end local v5    # "rowId":I
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v6    # "rowId":I
    :goto_1
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 156
    .end local v0    # "e":Landroid/os/RemoteException;
    move v5, v6

    goto :goto_5

    .line 151
    .end local v6    # "rowId":I
    .restart local v5    # "rowId":I
    :catch_3
    move-exception v0

    move v6, v5

    .line 152
    .end local v5    # "rowId":I
    .local v0, "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    .restart local v6    # "rowId":I
    :goto_2
    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/api/ServerApiException;->printStackTrace()V

    .line 155
    .end local v0    # "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    :goto_3
    move v5, v6

    goto :goto_5

    .line 126
    .end local v6    # "rowId":I
    .end local v10    # "share":Lcom/sec/internal/ims/csh/IContentShare;
    .end local v11    # "info":Lcom/sec/internal/ims/csh/CshInfo;
    .end local v12    # "vshSession":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    .restart local v5    # "rowId":I
    :cond_2
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 159
    .end local v9    # "i":I
    :cond_3
    :goto_5
    goto/16 :goto_a

    .line 93
    .end local v8    # "shareid":Ljava/lang/String;
    :cond_4
    const/4 v0, 0x0

    move v8, v5

    move v5, v0

    .local v5, "i":I
    .local v8, "rowId":I
    :goto_6
    iget-object v0, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/CshCache;->getSize()I

    move-result v0

    if-ge v5, v0, :cond_6

    .line 94
    iget-object v0, v1, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->mCache:Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/csh/CshCache;->getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;

    move-result-object v9

    .line 95
    .local v9, "share":Lcom/sec/internal/ims/csh/IContentShare;
    instance-of v0, v9, Lcom/sec/internal/ims/csh/VideoShare;

    if-nez v0, :cond_5

    .line 96
    goto/16 :goto_9

    .line 98
    :cond_5
    invoke-interface {v9}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v10

    .line 99
    .local v10, "info":Lcom/sec/internal/ims/csh/CshInfo;
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v10}, Lcom/sec/internal/ims/csh/CshInfo;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 102
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getBinder(Ljava/lang/String;)Landroid/os/Binder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    iget-wide v11, v10, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 103
    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->getVideoSharingByID(Ljava/lang/String;)Lcom/sec/internal/tapi/service/api/VideoSharingImpl;

    move-result-object v11

    .line 104
    .local v11, "vshSession":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    :try_start_2
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0
    :try_end_2
    .catch Lcom/sec/internal/tapi/service/api/ServerApiException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_6

    add-int/lit8 v12, v8, 0x1

    .line 107
    .end local v8    # "rowId":I
    .local v12, "rowId":I
    :try_start_3
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget-wide v13, v10, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    .line 108
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget-object v8, v10, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 110
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    .line 109
    invoke-static {v8}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 111
    invoke-virtual {v11}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getDirection()Lcom/gsma/services/rcs/RcsService$Direction;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 112
    invoke-virtual {v11}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getTimeStamp()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 113
    invoke-virtual {v11}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getState()Lcom/gsma/services/rcs/sharing/video/VideoSharing$State;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 114
    invoke-virtual {v11}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getVideoEncoding()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget v8, v10, Lcom/sec/internal/ims/csh/CshInfo;->videoWidth:I

    .line 115
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    iget v8, v10, Lcom/sec/internal/ims/csh/CshInfo;->videoHeight:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    .line 116
    invoke-virtual {v11}, Lcom/sec/internal/tapi/service/api/VideoSharingImpl;->getOrientation()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;
    :try_end_3
    .catch Lcom/sec/internal/tapi/service/api/ServerApiException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_4

    .line 121
    move v8, v12

    goto :goto_9

    .line 119
    :catch_4
    move-exception v0

    move v8, v12

    goto :goto_7

    .line 117
    :catch_5
    move-exception v0

    move v8, v12

    goto :goto_8

    .line 119
    .end local v12    # "rowId":I
    .restart local v8    # "rowId":I
    :catch_6
    move-exception v0

    .line 120
    .local v0, "e":Landroid/os/RemoteException;
    :goto_7
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    goto :goto_9

    .line 117
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_7
    move-exception v0

    .line 118
    .local v0, "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    :goto_8
    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/api/ServerApiException;->printStackTrace()V

    .line 121
    .end local v0    # "e":Lcom/sec/internal/tapi/service/api/ServerApiException;
    nop

    .line 93
    .end local v9    # "share":Lcom/sec/internal/ims/csh/IContentShare;
    .end local v10    # "info":Lcom/sec/internal/ims/csh/CshInfo;
    .end local v11    # "vshSession":Lcom/sec/internal/tapi/service/api/VideoSharingImpl;
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_6

    .line 123
    .end local v5    # "i":I
    :cond_6
    move v5, v8

    .line 163
    .end local v8    # "rowId":I
    .local v5, "rowId":I
    :goto_a
    sget-object v0, Lcom/sec/internal/tapi/service/provider/VideoSharingProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cm.getCount() = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/database/MatrixCursor;->getCount()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    return-object v4
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 169
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
