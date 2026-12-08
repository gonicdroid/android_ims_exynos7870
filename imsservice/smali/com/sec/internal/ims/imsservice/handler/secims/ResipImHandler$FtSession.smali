.class final Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;
.super Ljava/lang/Object;
.source "ResipImHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FtSession"
.end annotation


# instance fields
.field public mAcceptCallback:Landroid/os/Message;

.field public mCancelCallback:Landroid/os/Message;

.field public mCancelParams:Lcom/sec/internal/ims/im/event/RejectFtSessionParams;

.field public mFileTransferId:Ljava/lang/String;

.field public mHandle:I

.field public mId:I

.field public mStartCallback:Landroid/os/Message;

.field public mStartSessionHandleCallback:Landroid/os/Message;

.field public mUaHandle:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 467
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;->mId:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$1;

    .line 467
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler$FtSession;-><init>()V

    return-void
.end method
