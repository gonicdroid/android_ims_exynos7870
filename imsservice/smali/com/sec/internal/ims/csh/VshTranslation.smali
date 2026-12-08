.class public Lcom/sec/internal/ims/csh/VshTranslation;
.super Ljava/lang/Object;
.source "VshTranslation.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final sIntentFilter:Landroid/content/IntentFilter;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    const-class v0, Lcom/sec/internal/ims/csh/VshTranslation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    .line 35
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    .line 43
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_CONTENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 44
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_ACCEPT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 45
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_CANCEL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 46
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.TOGGLE_CAMERA"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 47
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.CHANGE_VIDEO_ORIENTATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/csh/VideoShareModule;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "vshServiceModule"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Lcom/sec/internal/ims/csh/VshTranslation$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/csh/VshTranslation$1;-><init>(Lcom/sec/internal/ims/csh/VshTranslation;)V

    iput-object v0, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 51
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Create VshTranslation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mContext:Landroid/content/Context;

    .line 53
    iput-object p2, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    sget-object v2, Lcom/sec/internal/ims/csh/VshTranslation;->sIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 55
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/csh/VshTranslation;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VshTranslation;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestNewShare(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/csh/VshTranslation;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VshTranslation;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestAcceptShare(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/csh/VshTranslation;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VshTranslation;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestCancelShare(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/csh/VshTranslation;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VshTranslation;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestToggleCamera(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/csh/VshTranslation;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/csh/VshTranslation;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 33
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestChangeSurfaceOrientation(Landroid/content/Intent;)V

    return-void
.end method

.method private broadcastIntent(Landroid/content/Intent;)V
    .locals 3
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 294
    sget-object v0, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 296
    return-void
.end method

.method private requestAcceptShare(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 97
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 98
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestAcceptShare: extras "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 101
    .local v1, "sharedId":J
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->acceptShare(J)V

    .line 102
    return-void
.end method

.method private requestCancelShare(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 110
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 111
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestCancelShare: extras "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 114
    .local v1, "sharedId":J
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->cancelShare(J)V

    .line 116
    return-void
.end method

.method private requestChangeSurfaceOrientation(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 134
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 135
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestChangeSurfaceOrientation: extras "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 137
    .local v1, "sharedId":J
    const-string v3, "com.sec.rcs.mediatransfer.csh.extra.SURFACE_ORIENTATION"

    const/4 v4, -0x1

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 139
    .local v3, "orientation":I
    iget-object v4, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v4, v1, v2, v3}, Lcom/sec/internal/ims/csh/VideoShareModule;->changeSurfaceOrientation(JI)V

    .line 141
    return-void
.end method

.method private requestNewShare(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 85
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 86
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestNewShare: extras "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.CONTACT_URI"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 88
    .local v1, "contactUri":Landroid/net/Uri;
    const-string v2, "com.sec.rcs.mediatransfer.csh.extra.FILE_PATH"

    const-string v3, "com.sec.rcs.videosharing.LIVE_VIDEO_CONTENTPATH"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 90
    .local v2, "videoPath":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->createShare(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Ljava/util/concurrent/Future;

    .line 91
    return-void
.end method

.method private requestToggleCamera(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 122
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 123
    .local v0, "extras":Landroid/os/Bundle;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "requestToggleCamera: extras "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 126
    .local v1, "sharedId":J
    iget-object v3, p0, Lcom/sec/internal/ims/csh/VshTranslation;->mServiceModule:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/csh/VideoShareModule;->toggleCamera(J)V

    .line 128
    return-void
.end method


# virtual methods
.method public broadcastApproachingVsMaxDuration(JI)V
    .locals 2
    .param p1, "sharedId"    # J
    .param p3, "remainingTime"    # I

    .line 278
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 279
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 280
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.APPROCHING_VS_MAX_DURATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 281
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 282
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.REMAINING_TIME"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 283
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 284
    return-void
.end method

.method public broadcastCanceled(JLcom/sec/ims/util/ImsUri;II)V
    .locals 3
    .param p1, "sharedId"    # J
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "shareDirection"    # I
    .param p5, "notificationReason"    # I

    .line 181
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 182
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 183
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_CANCELED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 184
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 185
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "com.sec.rcs.mediatransfer.csh.extra.CONTACT_URI"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 186
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.REASON"

    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 187
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_DIRECTION"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 188
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 189
    return-void
.end method

.method public broadcastCommunicationError()V
    .locals 2

    .line 216
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 217
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 218
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_LCOMMUNICATION_ERROR"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 219
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 220
    return-void
.end method

.method public broadcastConnected(JLcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "sharedId"    # J
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;

    .line 201
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 202
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 203
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_CONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 204
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 205
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "com.sec.rcs.mediatransfer.csh.extra.CONTACT_URI"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 206
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 207
    return-void
.end method

.method public broadcastCshCamError()V
    .locals 2

    .line 248
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 249
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 250
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.CSH_CAM_ERROR"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 251
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 252
    return-void
.end method

.method public broadcastCshServiceNotReady()V
    .locals 2

    .line 261
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 262
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 263
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.CSH_SERVICE_NOT_READY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 265
    return-void
.end method

.method public broadcastIncomming(JLcom/sec/ims/util/ImsUri;Ljava/lang/String;)V
    .locals 3
    .param p1, "sharedId"    # J
    .param p3, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "filePath"    # Ljava/lang/String;

    .line 156
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 157
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 158
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_INCOMING"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 160
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.SHARE_TYPE"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 161
    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "com.sec.rcs.mediatransfer.csh.extra.CONTACT_URI"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 162
    const-string v1, "com.sec.rcs.mediatransfer.csh.extra.FILE_PATH"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 164
    return-void
.end method

.method public broadcastServiceNotReady()V
    .locals 2

    .line 241
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 242
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 243
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_SERVICE_NOT_READY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 245
    return-void
.end method

.method public broadcastServiceReady()V
    .locals 2

    .line 228
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 229
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 230
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.SHARE_SERVICE_READY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 231
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/csh/VshTranslation;->broadcastIntent(Landroid/content/Intent;)V

    .line 232
    return-void
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 302
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 303
    .local v0, "action":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/csh/VshTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Received intent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_CONTENT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 305
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestNewShare(Landroid/content/Intent;)V

    goto :goto_0

    .line 306
    :cond_0
    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_ACCEPT"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 307
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestAcceptShare(Landroid/content/Intent;)V

    goto :goto_0

    .line 308
    :cond_1
    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.SHARE_CANCEL"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 309
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestCancelShare(Landroid/content/Intent;)V

    goto :goto_0

    .line 310
    :cond_2
    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.TOGGLE_CAMERA"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 311
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestToggleCamera(Landroid/content/Intent;)V

    goto :goto_0

    .line 312
    :cond_3
    const-string v1, "com.sec.rcs.mediatransfer.vsh.action.CHANGE_VIDEO_ORIENTATION"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 314
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/csh/VshTranslation;->requestChangeSurfaceOrientation(Landroid/content/Intent;)V

    .line 316
    :cond_4
    :goto_0
    return-void
.end method
