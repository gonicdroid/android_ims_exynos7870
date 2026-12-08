.class Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
.super Ljava/lang/Object;
.source "ResipVolteHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Call"
.end annotation


# instance fields
.field isConference:Z

.field mCallType:I

.field mLock:Ljava/util/concurrent/CountDownLatch;

.field mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

.field mPeer:Lcom/sec/ims/util/NameAddr;

.field mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

.field mSessionId:I

.field mUa:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V
    .locals 2
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "mdn"    # Ljava/lang/String;

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 213
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 214
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 216
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 219
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 220
    new-instance v0, Lcom/sec/ims/util/NameAddr;

    invoke-direct {v0, p3, p2}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    .line 221
    iput v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 222
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/NameAddr;)V
    .locals 2
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "addr"    # Lcom/sec/ims/util/NameAddr;

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 213
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 214
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 216
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 225
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 226
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    .line 227
    iput v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 228
    return-void
.end method
