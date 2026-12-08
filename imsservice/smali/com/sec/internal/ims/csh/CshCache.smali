.class public Lcom/sec/internal/ims/csh/CshCache;
.super Ljava/lang/Object;
.source "CshCache.java"


# static fields
.field private static LOG_TAG:Ljava/lang/String;

.field private static imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

.field private static imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

.field private static sInstance:Lcom/sec/internal/ims/csh/CshCache;


# instance fields
.field private final mSessions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/csh/IContentShare;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lcom/sec/internal/ims/csh/CshCache;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/CshCache;->LOG_TAG:Ljava/lang/String;

    .line 24
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/csh/CshCache;->sInstance:Lcom/sec/internal/ims/csh/CshCache;

    .line 25
    sput-object v0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    .line 26
    sput-object v0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    .line 30
    return-void
.end method

.method public static getInstance()Lcom/sec/internal/ims/csh/CshCache;
    .locals 1

    .line 47
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->sInstance:Lcom/sec/internal/ims/csh/CshCache;

    if-nez v0, :cond_0

    .line 48
    new-instance v0, Lcom/sec/internal/ims/csh/CshCache;

    invoke-direct {v0}, Lcom/sec/internal/ims/csh/CshCache;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/csh/CshCache;->sInstance:Lcom/sec/internal/ims/csh/CshCache;

    .line 50
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->sInstance:Lcom/sec/internal/ims/csh/CshCache;

    return-object v0
.end method

.method public static getInstance(Lcom/sec/internal/ims/csh/IIshServiceInterface;)Lcom/sec/internal/ims/csh/CshCache;
    .locals 1
    .param p0, "imsService"    # Lcom/sec/internal/ims/csh/IIshServiceInterface;

    .line 33
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    if-nez v0, :cond_0

    .line 34
    sput-object p0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    .line 36
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/csh/CshCache;->getInstance()Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance(Lcom/sec/internal/ims/csh/IvshServiceInterface;)Lcom/sec/internal/ims/csh/CshCache;
    .locals 1
    .param p0, "imsService"    # Lcom/sec/internal/ims/csh/IvshServiceInterface;

    .line 40
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    if-nez v0, :cond_0

    .line 41
    sput-object p0, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    .line 43
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/csh/CshCache;->getInstance()Lcom/sec/internal/ims/csh/CshCache;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public deleteSession(I)V
    .locals 3
    .param p1, "sessionId"    # I

    .line 88
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove share sessionId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 90
    return-void
.end method

.method public getSession(I)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 1
    .param p1, "sessionId"    # I

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/IContentShare;

    .line 67
    .local v0, "session":Lcom/sec/internal/ims/csh/IContentShare;
    return-object v0
.end method

.method public getSession(J)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 4
    .param p1, "sharedId"    # J

    .line 72
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 73
    iget-object v1, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/csh/IContentShare;

    .line 74
    .local v1, "session":Lcom/sec/internal/ims/csh/IContentShare;
    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/csh/CshInfo;->shareId:J

    cmp-long v2, p1, v2

    if-nez v2, :cond_0

    .line 75
    return-object v1

    .line 72
    .end local v1    # "session":Lcom/sec/internal/ims/csh/IContentShare;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 78
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSessionAt(I)Lcom/sec/internal/ims/csh/IContentShare;
    .locals 1
    .param p1, "idx"    # I

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/IContentShare;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    return v0
.end method

.method public init()V
    .locals 2

    .line 54
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 57
    return-void
.end method

.method public newIncommingImageShare(Lcom/sec/internal/ims/csh/ImageShareModule;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/csh/IshFileTransfer;)Lcom/sec/internal/ims/csh/ImageShare;
    .locals 3
    .param p1, "service"    # Lcom/sec/internal/ims/csh/ImageShareModule;
    .param p2, "sessionId"    # I
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "ft"    # Lcom/sec/internal/ims/csh/IshFileTransfer;

    .line 118
    new-instance v0, Lcom/sec/internal/ims/csh/CshInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/csh/CshInfo;-><init>()V

    .line 120
    .local v0, "info":Lcom/sec/internal/ims/csh/CshInfo;
    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 121
    const/4 v1, 0x1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    .line 123
    iput-object p3, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 124
    invoke-virtual {p4}, Lcom/sec/internal/ims/csh/IshFileTransfer;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/StorageEnvironment;->generateStorePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 125
    invoke-virtual {p4}, Lcom/sec/internal/ims/csh/IshFileTransfer;->getSize()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataSize:J

    .line 127
    invoke-virtual {p4}, Lcom/sec/internal/ims/csh/IshFileTransfer;->getMimeType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->mimeType:Ljava/lang/String;

    .line 129
    new-instance v1, Lcom/sec/internal/ims/csh/ImageShare;

    sget-object v2, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-direct {v1, v2, p1, v0}, Lcom/sec/internal/ims/csh/ImageShare;-><init>(Lcom/sec/internal/ims/csh/IIshServiceInterface;Lcom/sec/internal/ims/csh/ImageShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V

    .line 130
    .local v1, "session":Lcom/sec/internal/ims/csh/ImageShare;
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/csh/ImageShare;->setSessionId(I)V

    .line 131
    return-object v1
.end method

.method public newIncommingVideoShare(Lcom/sec/internal/ims/csh/VideoShareModule;ILcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/csh/VideoShare;
    .locals 3
    .param p1, "service"    # Lcom/sec/internal/ims/csh/VideoShareModule;
    .param p2, "sessionId"    # I
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "videoPath"    # Ljava/lang/String;

    .line 152
    new-instance v0, Lcom/sec/internal/ims/csh/CshInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/csh/CshInfo;-><init>()V

    .line 154
    .local v0, "info":Lcom/sec/internal/ims/csh/CshInfo;
    const/4 v1, 0x0

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 155
    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    .line 156
    iput-object p3, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 157
    iput-object p4, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 162
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare;

    sget-object v2, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-direct {v1, v2, p1, v0}, Lcom/sec/internal/ims/csh/VideoShare;-><init>(Lcom/sec/internal/ims/csh/IvshServiceInterface;Lcom/sec/internal/ims/csh/VideoShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V

    .line 163
    .local v1, "session":Lcom/sec/internal/ims/csh/VideoShare;
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/csh/VideoShare;->setSessionId(I)V

    .line 164
    return-object v1
.end method

.method public newOutgoingImageShare(Lcom/sec/internal/ims/csh/ImageShareModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/csh/ImageShare;
    .locals 3
    .param p1, "service"    # Lcom/sec/internal/ims/csh/ImageShareModule;
    .param p2, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "filePath"    # Ljava/lang/String;

    .line 103
    new-instance v0, Lcom/sec/internal/ims/csh/CshInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/csh/CshInfo;-><init>()V

    .line 104
    .local v0, "info":Lcom/sec/internal/ims/csh/CshInfo;
    const/4 v1, 0x1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 105
    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    .line 107
    iput-object p2, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 108
    iput-object p3, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 110
    new-instance v1, Lcom/sec/internal/ims/csh/ImageShare;

    sget-object v2, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForIsh:Lcom/sec/internal/ims/csh/IIshServiceInterface;

    invoke-direct {v1, v2, p1, v0}, Lcom/sec/internal/ims/csh/ImageShare;-><init>(Lcom/sec/internal/ims/csh/IIshServiceInterface;Lcom/sec/internal/ims/csh/ImageShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V

    .line 112
    .local v1, "session":Lcom/sec/internal/ims/csh/ImageShare;
    return-object v1
.end method

.method public newOutgoingVideoShare(Lcom/sec/internal/ims/csh/VideoShareModule;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/csh/VideoShare;
    .locals 3
    .param p1, "service"    # Lcom/sec/internal/ims/csh/VideoShareModule;
    .param p2, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "videoPath"    # Ljava/lang/String;

    .line 136
    new-instance v0, Lcom/sec/internal/ims/csh/CshInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/csh/CshInfo;-><init>()V

    .line 137
    .local v0, "info":Lcom/sec/internal/ims/csh/CshInfo;
    const/4 v1, 0x1

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    .line 138
    const/4 v1, 0x2

    iput v1, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareType:I

    .line 139
    iput-object p2, v0, Lcom/sec/internal/ims/csh/CshInfo;->shareContactUri:Lcom/sec/ims/util/ImsUri;

    .line 140
    iput-object p3, v0, Lcom/sec/internal/ims/csh/CshInfo;->dataPath:Ljava/lang/String;

    .line 145
    new-instance v1, Lcom/sec/internal/ims/csh/VideoShare;

    sget-object v2, Lcom/sec/internal/ims/csh/CshCache;->imsServiceForVsh:Lcom/sec/internal/ims/csh/IvshServiceInterface;

    invoke-direct {v1, v2, p1, v0}, Lcom/sec/internal/ims/csh/VideoShare;-><init>(Lcom/sec/internal/ims/csh/IvshServiceInterface;Lcom/sec/internal/ims/csh/VideoShareModule;Lcom/sec/internal/ims/csh/CshInfo;)V

    .line 147
    .local v1, "session":Lcom/sec/internal/ims/csh/VideoShare;
    return-object v1
.end method

.method public putSession(Lcom/sec/internal/ims/csh/IContentShare;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/csh/IContentShare;

    .line 83
    iget-object v0, p0, Lcom/sec/internal/ims/csh/CshCache;->mSessions:Landroid/util/SparseArray;

    invoke-interface {p1}, Lcom/sec/internal/ims/csh/IContentShare;->getSessionId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 84
    sget-object v0, Lcom/sec/internal/ims/csh/CshCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Added share ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/csh/IContentShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void
.end method
