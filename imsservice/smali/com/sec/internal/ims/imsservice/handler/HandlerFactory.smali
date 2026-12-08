.class public abstract Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;
.super Ljava/lang/Object;
.source "HandlerFactory.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field protected static mAndroidVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

.field protected static mEucHandler:Lcom/sec/internal/ims/imsservice/handler/EucHandler;

.field protected static mImHandler:Lcom/sec/internal/ims/imsservice/handler/ImHandler;

.field protected static mIshHandler:Lcom/sec/internal/ims/imsservice/handler/IshHandler;

.field protected static mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

.field protected static mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

.field protected static mOptionsHandler:Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;

.field protected static mPresenceHandler:Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;

.field protected static mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

.field protected static mSlmHandler:Lcom/sec/internal/ims/imsservice/handler/SlmHandler;

.field protected static mSmsHandler:Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

.field protected static mVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

.field protected static mVshHandler:Lcom/sec/internal/ims/imsservice/handler/VshHandler;

.field protected static mXdmHandler:Lcom/sec/internal/ims/imsservice/handler/XdmHandler;

.field private static sHandlerInstance:Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->LOG_TAG:Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    .line 32
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mAndroidVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    .line 33
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mEucHandler:Lcom/sec/internal/ims/imsservice/handler/EucHandler;

    .line 34
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mImHandler:Lcom/sec/internal/ims/imsservice/handler/ImHandler;

    .line 35
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mIshHandler:Lcom/sec/internal/ims/imsservice/handler/IshHandler;

    .line 36
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mOptionsHandler:Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;

    .line 37
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mPresenceHandler:Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;

    .line 38
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSmsHandler:Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

    .line 39
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVshHandler:Lcom/sec/internal/ims/imsservice/handler/VshHandler;

    .line 40
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mXdmHandler:Lcom/sec/internal/ims/imsservice/handler/XdmHandler;

    .line 41
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSlmHandler:Lcom/sec/internal/ims/imsservice/handler/SlmHandler;

    .line 42
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    .line 43
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    .line 44
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    .line 46
    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->sHandlerInstance:Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0
    .param p1, "serviceLooper"    # Landroid/os/Looper;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    return-void
.end method

.method public static createStackHandler(Landroid/os/Looper;Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;
    .locals 1
    .param p0, "serviceLooper"    # Landroid/os/Looper;
    .param p1, "context"    # Landroid/content/Context;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipHandlerFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->sHandlerInstance:Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    .line 50
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->sHandlerInstance:Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    return-object v0
.end method

.method public static getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;
    .locals 2

    .line 54
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->sHandlerInstance:Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    if-nez v0, :cond_0

    .line 55
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "StackHandler is not created."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    const/4 v0, 0x0

    return-object v0

    .line 58
    :cond_0
    return-object v0
.end method


# virtual methods
.method public getEucHandler()Lcom/sec/internal/ims/imsservice/handler/EucHandler;
    .locals 1

    .line 98
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mEucHandler:Lcom/sec/internal/ims/imsservice/handler/EucHandler;

    return-object v0
.end method

.method public getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;
    .locals 1

    .line 102
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mImHandler:Lcom/sec/internal/ims/imsservice/handler/ImHandler;

    return-object v0
.end method

.method public getIshHandler()Lcom/sec/internal/ims/csh/IIshServiceInterface;
    .locals 1

    .line 106
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mIshHandler:Lcom/sec/internal/ims/imsservice/handler/IshHandler;

    return-object v0
.end method

.method public getMediaHandler()Lcom/sec/internal/ims/imsservice/handler/MediaHandler;
    .locals 1

    .line 94
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    return-object v0
.end method

.method public getMiscHandler()Lcom/sec/internal/ims/imsservice/handler/MiscHandler;
    .locals 1

    .line 138
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    return-object v0
.end method

.method public getOptionsHandler()Lcom/sec/internal/ims/options/IOptionsServiceInterface;
    .locals 1

    .line 110
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mOptionsHandler:Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;

    return-object v0
.end method

.method public getPresenceHandler()Lcom/sec/internal/ims/presence/IPresenceStackInterface;
    .locals 1

    .line 114
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mPresenceHandler:Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;

    return-object v0
.end method

.method public getRawSipHandler()Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;
    .locals 1

    .line 134
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    return-object v0
.end method

.method public getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;
    .locals 1

    .line 130
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSlmHandler:Lcom/sec/internal/ims/imsservice/handler/SlmHandler;

    return-object v0
.end method

.method public getSmsHandler()Lcom/sec/internal/ims/imsservice/handler/SmsHandler;
    .locals 1

    .line 118
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSmsHandler:Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

    return-object v0
.end method

.method public getVolteStackAdaptor()Lcom/sec/internal/ims/imsservice/handler/VolteHandler;
    .locals 1

    .line 89
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    return-object v0
.end method

.method public getVshHandler()Lcom/sec/internal/ims/csh/IvshServiceInterface;
    .locals 1

    .line 122
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVshHandler:Lcom/sec/internal/ims/imsservice/handler/VshHandler;

    return-object v0
.end method

.method public getXdmHandler()Lcom/sec/internal/ims/presence/IXdmStackInterface;
    .locals 1

    .line 126
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mXdmHandler:Lcom/sec/internal/ims/imsservice/handler/XdmHandler;

    return-object v0
.end method

.method public init()V
    .locals 2

    .line 65
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/VolteHandler;->init()V

    .line 66
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mAndroidVolteHandler:Lcom/sec/internal/ims/imsservice/handler/VolteHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/VolteHandler;->init()V

    .line 67
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/MediaHandler;->init()V

    .line 70
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mEucHandler:Lcom/sec/internal/ims/imsservice/handler/EucHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/EucHandler;->init()V

    .line 71
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mImHandler:Lcom/sec/internal/ims/imsservice/handler/ImHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/ImHandler;->init()V

    .line 72
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mIshHandler:Lcom/sec/internal/ims/imsservice/handler/IshHandler;

    if-eqz v0, :cond_1

    .line 73
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/IshHandler;->init()V

    .line 75
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mOptionsHandler:Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/OptionsHandler;->init()V

    .line 76
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mPresenceHandler:Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/PresenceHandler;->init()V

    .line 77
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSmsHandler:Lcom/sec/internal/ims/imsservice/handler/SmsHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/SmsHandler;->init()V

    .line 78
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mSlmHandler:Lcom/sec/internal/ims/imsservice/handler/SlmHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/SlmHandler;->init()V

    .line 79
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mVshHandler:Lcom/sec/internal/ims/imsservice/handler/VshHandler;

    if-eqz v0, :cond_2

    .line 80
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/VshHandler;->init()V

    .line 82
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mXdmHandler:Lcom/sec/internal/ims/imsservice/handler/XdmHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/XdmHandler;->init()V

    .line 83
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMiscHandler:Lcom/sec/internal/ims/imsservice/handler/MiscHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/MiscHandler;->init()V

    .line 84
    sget-object v0, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mRawSipHandler:Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/RawSipHandler;->init()V

    .line 85
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->mMediaHandler:Lcom/sec/internal/ims/imsservice/handler/MediaHandler;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->initMediaJni(Ljava/lang/Object;)V

    .line 86
    return-void
.end method
