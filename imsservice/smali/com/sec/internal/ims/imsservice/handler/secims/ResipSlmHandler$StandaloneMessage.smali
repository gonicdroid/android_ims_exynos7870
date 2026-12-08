.class public final Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;
.super Ljava/lang/Object;
.source "ResipSlmHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StandaloneMessage"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;
    }
.end annotation


# instance fields
.field public isFile:Z

.field public mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

.field public mFileSize:J

.field public mId:I

.field public mIncomingFtSession:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/FtIncomingSession;

.field public mIsChatbotMessage:Z

.field public mMode:Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage$Mode;

.field public mSessionHandle:Ljava/lang/Integer;

.field public mStatusCallback:Landroid/os/Message;

.field public mUaHandle:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 176
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mId:I

    .line 177
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mSessionHandle:Ljava/lang/Integer;

    .line 179
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler$StandaloneMessage;->mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

    return-void
.end method
