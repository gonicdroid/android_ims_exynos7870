.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;
.super Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;
.source "ResipHandlerFactory.java"


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 1
    .param p1, "serviceLooper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 26
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;-><init>(Landroid/os/Looper;)V

    .line 28
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mAndroidVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    .line 30
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMediaHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    .line 31
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVshHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mVshHandler:Lcom/sec/internal/ims/imsservice/handler/VshHandler;

    .line 32
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipIshHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mIshHandler:Lcom/sec/internal/ims/imsservice/handler/IshHandler;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSmsHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSmsHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mSmsHandler:Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

    .line 35
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipOptionsHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipOptionsHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mOptionsHandler:Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipPresenceHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mPresenceHandler:Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;

    .line 37
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory$1;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory$1;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mXdmHandler:Lcom/sec/internal/ims/imsservice/handler/XdmHandler;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipImHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mImHandler:Lcom/sec/internal/ims/imsservice/handler/ImHandler;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipSlmHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mSlmHandler:Lcom/sec/internal/ims/imsservice/handler/SlmHandler;

    .line 41
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipEucHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mEucHandler:Lcom/sec/internal/ims/imsservice/handler/EucHandler;

    .line 42
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;

    invoke-direct {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    .line 43
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipRawSipHandler;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipRawSipHandler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory$2;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory$2;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;Landroid/os/Looper;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    .line 48
    return-void
.end method


# virtual methods
.method public getMiscHandler()Lcom/sec/internal/ims/imsservice/handler/MiscHandler;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    return-object v0
.end method

.method public getRawSipHandler()Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;
    .locals 1

    .line 63
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    return-object v0
.end method

.method public getVolteStackAdaptor()Lcom/sec/internal/ims/imsservice/handler/VolteHandler;
    .locals 1

    .line 57
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;->mAndroidVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    return-object v0
.end method

.method public init()V
    .locals 0

    .line 52
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->init()V

    .line 53
    return-void
.end method
