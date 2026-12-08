.class public Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;
.super Ljava/lang/Object;
.source "VshVideoDisplayParams.java"


# instance fields
.field public mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

.field public mSessionId:I

.field public mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

.field public mViewType:Lcom/sec/internal/ims/csh/VshViewType;


# direct methods
.method public constructor <init>(ILcom/sec/internal/ims/csh/VshViewType;Lcom/sec/internal/ims/csh/VideoDisplay;Lcom/sec/internal/ims/csh/ICshSuccessCallback;)V
    .locals 0
    .param p1, "sessionId"    # I
    .param p2, "viewType"    # Lcom/sec/internal/ims/csh/VshViewType;
    .param p3, "videoDisplay"    # Lcom/sec/internal/ims/csh/VideoDisplay;
    .param p4, "callback"    # Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mSessionId:I

    .line 27
    iput-object p2, p0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mViewType:Lcom/sec/internal/ims/csh/VshViewType;

    .line 28
    iput-object p3, p0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mVideoDisplay:Lcom/sec/internal/ims/csh/VideoDisplay;

    .line 29
    iput-object p4, p0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mCallback:Lcom/sec/internal/ims/csh/ICshSuccessCallback;

    .line 30
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VshVideoDisplayParams #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/csh/event/VshVideoDisplayParams;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
