.class public Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
.super Lcom/sec/internal/ims/im/FtMessage;
.source "FtHttpIncomingMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder2;,
        Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;
    }
.end annotation


# static fields
.field private static final EVENT_DOWNLOAD_CANCELED:I = 0x67

.field private static final EVENT_DOWNLOAD_COMPLETED:I = 0x66

.field private static final EVENT_DOWNLOAD_PROGRESS:I = 0x65

.field private static final EVENT_DOWNLOAD_THUMBNAIL_CANCELED:I = 0x6a

.field private static final EVENT_DOWNLOAD_THUMBNAIL_COMPLETED:I = 0x68

.field private static final EVENT_DOWNLOAD_THUMBNAIL_FAILED:I = 0x69

.field private static final EVENT_RETRY_DOWNLOAD:I = 0x6b

.field private static final EVENT_RETRY_THUMBNAIL_DOWNLOAD:I = 0x6c

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDataUrl:Ljava/net/URL;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder<",
            "*>;)V"
        }
    .end annotation

    .line 92
    .local p1, "builder":Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;, "Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder<*>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/FtMessage;-><init>(Lcom/sec/internal/ims/im/FtMessage$Builder;)V

    .line 93
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "data url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->access$100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :try_start_0
    invoke-static {p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->access$100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    new-instance v0, Ljava/net/URL;

    invoke-static {p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->access$100(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mDataUrl:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :cond_0
    nop

    .line 102
    return-void

    .line 98
    :catch_0
    move-exception v0

    .line 99
    .local v0, "e":Ljava/net/MalformedURLException;
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    .line 100
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Malformed data url"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/im/FtHttpIncomingMessage;)Ljava/net/URL;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    .line 52
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mDataUrl:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$1602(Lcom/sec/internal/ims/im/FtHttpIncomingMessage;Ljava/net/URL;)Ljava/net/URL;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    .param p1, "x1"    # Ljava/net/URL;

    .line 52
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mDataUrl:Ljava/net/URL;

    return-object p1
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 52
    sget-object v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static builder()Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder<",
            "*>;"
        }
    .end annotation

    .line 88
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder2;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage$1;)V

    return-object v0
.end method


# virtual methods
.method protected createFtStateMachine(Ljava/lang/String;Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 979
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FtHttpIncomingMessage#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$FtHttpStateMachine;-><init>(Lcom/sec/internal/ims/im/FtHttpIncomingMessage;Ljava/lang/String;Landroid/os/Looper;)V

    return-object v0
.end method

.method public getDataUrl()Ljava/lang/String;
    .locals 1

    .line 970
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mDataUrl:Ljava/net/URL;

    if-eqz v0, :cond_0

    .line 971
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 974
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getParamsforDl(Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 983
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 984
    .local v0, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpDLUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 985
    const-string/jumbo v1, "url"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mImdnId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 987
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mImdnId:Ljava/lang/String;

    const-string v2, "id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConversationId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 990
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mConversationId:Ljava/lang/String;

    const-string v2, "ci"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v1, :cond_2

    .line 993
    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "op"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    :cond_2
    return-object v0
.end method

.method public getStateId()I
    .locals 1

    .line 951
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getStateId()I

    move-result v0

    return v0
.end method

.method public getStateName()Ljava/lang/String;
    .locals 1

    .line 956
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getState()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTransferMech()I
    .locals 1

    .line 961
    const/4 v0, 0x1

    return v0
.end method

.method public isAutoResumable()Z
    .locals 2

    .line 966
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "cancel_for_deregi_promptly"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public receiveTransfer()V
    .locals 3

    .line 946
    iget-object v0, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->mStateMachine:Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 947
    return-void
.end method
