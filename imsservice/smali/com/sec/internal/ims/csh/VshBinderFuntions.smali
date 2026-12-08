.class public Lcom/sec/internal/ims/csh/VshBinderFuntions;
.super Lcom/sec/internal/ims/csh/IVshRemoteClient$Stub;
.source "VshBinderFuntions.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

.field private final surfaceArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    const-class v0, Lcom/sec/internal/ims/csh/VshBinderFuntions;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 28
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/IVshRemoteClient$Stub;-><init>()V

    .line 26
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->surfaceArray:Landroid/util/SparseArray;

    .line 29
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/csh/VideoShareModule;

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 30
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private close(JLandroid/view/Surface;Z)I
    .locals 8
    .param p1, "videoShareId"    # J
    .param p3, "surface"    # Landroid/view/Surface;
    .param p4, "endShare"    # Z

    .line 76
    sget-object v0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Calling close in initialized state."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_0

    .line 79
    const/4 v0, -0x1

    return v0

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 83
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 84
    sget-object v2, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Session is not found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return v1

    .line 88
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getSessionId()I

    move-result v2

    .line 89
    .local v2, "sessionId":I
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->surfaceArray:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Surface;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->release(Landroid/view/Surface;)V

    .line 90
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->surfaceArray:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 92
    new-instance v3, Lcom/sec/internal/ims/csh/VideoDisplay;

    invoke-direct {v3, p3, v1}, Lcom/sec/internal/ims/csh/VideoDisplay;-><init>(Landroid/view/Surface;I)V

    .line 94
    .local v3, "vd":Lcom/sec/internal/ims/csh/VideoDisplay;
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v4

    iget v4, v4, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    .line 95
    sget-object v4, Lcom/sec/internal/ims/csh/VshViewType;->LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

    .local v4, "vt":Lcom/sec/internal/ims/csh/VshViewType;
    goto :goto_0

    .line 97
    .end local v4    # "vt":Lcom/sec/internal/ims/csh/VshViewType;
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/csh/VshViewType;->REMOTE:Lcom/sec/internal/ims/csh/VshViewType;

    .line 100
    .restart local v4    # "vt":Lcom/sec/internal/ims/csh/VshViewType;
    :goto_0
    new-instance v5, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getSessionId()I

    move-result v6

    new-instance v7, Lcom/sec/internal/ims/csh/VshBinderFuntions$2;

    invoke-direct {v7, p0}, Lcom/sec/internal/ims/csh/VshBinderFuntions$2;-><init>(Lcom/sec/internal/ims/csh/VshBinderFuntions;)V

    invoke-direct {v5, v6, v4, v3, v7}, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;-><init>(ILcom/sec/internal/ims/csh/VshViewType;Lcom/sec/internal/ims/csh/VideoDisplay;Lcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 112
    .local v5, "params":Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;
    iget-object v6, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/csh/VideoShareModule;->resetVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 114
    return v1
.end method

.method private open(JLandroid/view/Surface;IIII)I
    .locals 7
    .param p1, "videoShareId"    # J
    .param p3, "surface"    # Landroid/view/Surface;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "orientation"    # I
    .param p7, "color"    # I

    .line 34
    sget-object v0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Calling open in initialized state."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_3

    if-nez p3, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/csh/VideoShareModule;->getSession(J)Lcom/sec/internal/ims/csh/VideoShare;

    move-result-object v0

    .line 42
    .local v0, "session":Lcom/sec/internal/ims/csh/VideoShare;
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 43
    sget-object v2, Lcom/sec/internal/ims/csh/VshBinderFuntions;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Session is not found"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->release(Landroid/view/Surface;)V

    .line 45
    return v1

    .line 48
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->surfaceArray:Landroid/util/SparseArray;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getSessionId()I

    move-result v3

    invoke-virtual {v2, v3, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 50
    new-instance v2, Lcom/sec/internal/ims/csh/VideoDisplay;

    invoke-direct {v2, p3, p7}, Lcom/sec/internal/ims/csh/VideoDisplay;-><init>(Landroid/view/Surface;I)V

    .line 52
    .local v2, "vd":Lcom/sec/internal/ims/csh/VideoDisplay;
    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getContent()Lcom/sec/internal/ims/csh/CshInfo;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/csh/CshInfo;->shareDirection:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    .line 53
    sget-object v3, Lcom/sec/internal/ims/csh/VshViewType;->LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

    .local v3, "vt":Lcom/sec/internal/ims/csh/VshViewType;
    goto :goto_0

    .line 55
    .end local v3    # "vt":Lcom/sec/internal/ims/csh/VshViewType;
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/csh/VshViewType;->REMOTE:Lcom/sec/internal/ims/csh/VshViewType;

    .line 58
    .restart local v3    # "vt":Lcom/sec/internal/ims/csh/VshViewType;
    :goto_0
    new-instance v4, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;

    invoke-virtual {v0}, Lcom/sec/internal/ims/csh/VideoShare;->getSessionId()I

    move-result v5

    new-instance v6, Lcom/sec/internal/ims/csh/VshBinderFuntions$1;

    invoke-direct {v6, p0}, Lcom/sec/internal/ims/csh/VshBinderFuntions$1;-><init>(Lcom/sec/internal/ims/csh/VshBinderFuntions;)V

    invoke-direct {v4, v5, v3, v2, v6}, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;-><init>(ILcom/sec/internal/ims/csh/VshViewType;Lcom/sec/internal/ims/csh/VideoDisplay;Lcom/sec/internal/ims/csh/ICshSuccessCallback;)V

    .line 70
    .local v4, "params":Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;
    iget-object v5, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/csh/VideoShareModule;->setVshVideoDisplay(Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;)V

    .line 72
    return v1

    .line 37
    .end local v0    # "session":Lcom/sec/internal/ims/csh/VideoShare;
    .end local v2    # "vd":Lcom/sec/internal/ims/csh/VideoDisplay;
    .end local v3    # "vt":Lcom/sec/internal/ims/csh/VshViewType;
    .end local v4    # "params":Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;
    :cond_3
    :goto_1
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->release(Landroid/view/Surface;)V

    .line 38
    const/4 v0, -0x1

    return v0
.end method

.method private release(Landroid/view/Surface;)V
    .locals 0
    .param p1, "surface"    # Landroid/view/Surface;

    .line 156
    if-eqz p1, :cond_0

    .line 157
    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    .line 159
    :cond_0
    return-void
.end method


# virtual methods
.method public closeVshSource(JLandroid/view/Surface;Z)I
    .locals 1
    .param p1, "videoShareId"    # J
    .param p3, "surface"    # Landroid/view/Surface;
    .param p4, "endShare"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 126
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->close(JLandroid/view/Surface;Z)I

    move-result v0

    .line 127
    .local v0, "ret":I
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->release(Landroid/view/Surface;)V

    .line 128
    return v0
.end method

.method public openVshSource(JLandroid/view/Surface;IIII)I
    .locals 1
    .param p1, "videoShareId"    # J
    .param p3, "surface"    # Landroid/view/Surface;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "orientation"    # I
    .param p7, "color"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    invoke-direct/range {p0 .. p7}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->open(JLandroid/view/Surface;IIII)I

    move-result v0

    return v0
.end method

.method public setOrientationListenerType(II)I
    .locals 2
    .param p1, "type"    # I
    .param p2, "orientation"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 134
    const/4 v0, 0x1

    if-eq p2, v0, :cond_3

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    const/4 v0, 0x4

    if-eq p2, v0, :cond_0

    .line 148
    sget-object v0, Lcom/sec/internal/ims/csh/VshOrientation;->LANDSCAPE:Lcom/sec/internal/ims/csh/VshOrientation;

    .local v0, "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    goto :goto_0

    .line 145
    .end local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/csh/VshOrientation;->REVERSE_PORTRAIT:Lcom/sec/internal/ims/csh/VshOrientation;

    .line 146
    .restart local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    goto :goto_0

    .line 142
    .end local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/csh/VshOrientation;->FLIPPED_LANDSCAPE:Lcom/sec/internal/ims/csh/VshOrientation;

    .line 143
    .restart local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    goto :goto_0

    .line 139
    .end local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/csh/VshOrientation;->PORTRAIT:Lcom/sec/internal/ims/csh/VshOrientation;

    .line 140
    .restart local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    goto :goto_0

    .line 136
    .end local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/csh/VshOrientation;->LANDSCAPE:Lcom/sec/internal/ims/csh/VshOrientation;

    .line 137
    .restart local v0    # "vshOrientation":Lcom/sec/internal/ims/csh/VshOrientation;
    nop

    .line 151
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/csh/VideoShareModule;->setVshPhoneOrientation(Lcom/sec/internal/ims/csh/VshOrientation;)V

    .line 152
    const/4 v1, 0x0

    return v1
.end method
