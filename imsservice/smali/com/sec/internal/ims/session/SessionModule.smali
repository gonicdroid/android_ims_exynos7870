.class public Lcom/sec/internal/ims/session/SessionModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "SessionModule.java"

# interfaces
.implements Lcom/sec/internal/ims/im/ImSessionListener;
.implements Lcom/sec/internal/ims/im/ImMessageListener;
.implements Lcom/sec/internal/ims/im/IGetter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/session/SessionModule$AppInfo;
    }
.end annotation


# static fields
.field private static final EVENT_CLOSE_SESSION:I = 0x7

.field private static final EVENT_CONFIGURED:I = 0x8

.field private static final EVENT_INCOMING_MESSAGE:I = 0x4

.field private static final EVENT_INCOMING_SESSION:I = 0x1

.field private static final EVENT_REJECT_SESSION:I = 0x6

.field private static final EVENT_SEND_MESSAGE_FAILED:I = 0x5

.field private static final EVENT_SESSION_CLOSED:I = 0x3

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x2

.field public static final INTENT_FILTER_MESSAGE:Ljava/lang/String; = "com.gsma.services.rcs.extension.action.NEW_MESSAGING_SESSION"

.field public static final INTENT_FILTER_STREAM:Ljava/lang/String; = "com.gsma.services.rcs.extension.action.NEW_STREAMING_SESSION"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MIMETYPE_ALL:Ljava/lang/String; = "com.gsma.services.rcs/*"

.field public static final MIMETYPE_PREFIX:Ljava/lang/String; = "com.gsma.services.rcs/"

.field private static final MIME_TYPE_CPIM:Ljava/lang/String; = "message/cpim"

.field private static final MIME_TYPE_EN_CALL:Ljava/lang/String; = "application/vnd.gsma.encall+xml"

.field private static final MIME_TYPE_FT_HTTP:Ljava/lang/String; = "application/vnd.gsma.rcs-ft-http+xml"

.field private static final MIME_TYPE_IMDN:Ljava/lang/String; = "message/imdn+xml"

.field private static final MIME_TYPE_SHARED_MAP:Ljava/lang/String; = "application/vnd.gsma.sharedmap+xml"

.field private static final MIME_TYPE_SHARED_SKETCH:Ljava/lang/String; = "application/vnd.gsma.sharedsketch+xml"

.field public static final NAME:Ljava/lang/String;

.field private static final SERVICE_ID_CALL_COMPOSER:Ljava/lang/String; = "gsma.callcomposer"

.field private static final SERVICE_ID_POST_CALL:Ljava/lang/String; = "gsma.callunanswered"

.field private static final SERVICE_ID_SHARED_MAP:Ljava/lang/String; = "gsma.sharedmap"

.field private static final SERVICE_ID_SHARED_SKETCH:Ljava/lang/String; = "gsma.sharedsketch"

.field private static mInactivityTimeout:J

.field private static final sRequiredServices:[Ljava/lang/String;


# instance fields
.field private callState:I

.field private canRegisterExt:Z

.field private isEnableFailedMedia:Z

.field private isWaitingForCloseTagSendingComplete:Z

.field private mCallComposerTimerIdle:[I

.field private mCallList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private mComposerAuth:[Z

.field private mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private final mContext:Landroid/content/Context;

.field private final mIariTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private final mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/session/IMessagingSessionListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessagingSessionStates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession$SessionState;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessagingSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private final mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

.field private mPostCallAuth:[Z

.field private final mRegisteredServices:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRegistrationId:I

.field private final mServiceIDsFromMetaData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSharedMapAuth:[Z

.field private mSharedSketchAuth:[Z

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 111
    const-class v0, Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    .line 122
    const-class v0, Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/session/SessionModule;->NAME:Ljava/lang/String;

    .line 144
    const-string v0, "ec"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/session/SessionModule;->sRequiredServices:[Ljava/lang/String;

    .line 148
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/sec/internal/ims/session/SessionModule;->mInactivityTimeout:J

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 3
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 177
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    .line 151
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    .line 152
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    .line 153
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessionStates:Ljava/util/Map;

    .line 154
    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallComposerTimerIdle:[I

    .line 155
    new-array v1, v0, [Z

    fill-array-data v1, :array_1

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mComposerAuth:[Z

    .line 156
    new-array v1, v0, [Z

    fill-array-data v1, :array_2

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedMapAuth:[Z

    .line 157
    new-array v1, v0, [Z

    fill-array-data v1, :array_3

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedSketchAuth:[Z

    .line 158
    new-array v0, v0, [Z

    fill-array-data v0, :array_4

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mPostCallAuth:[Z

    .line 159
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 160
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->canRegisterExt:Z

    .line 164
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    .line 165
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegistrationId:I

    .line 166
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mServiceIDsFromMetaData:Ljava/util/List;

    .line 168
    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 169
    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isWaitingForCloseTagSendingComplete:Z

    .line 172
    iput v0, p0, Lcom/sec/internal/ims/session/SessionModule;->callState:I

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    .line 1242
    new-instance v0, Lcom/sec/internal/ims/session/SessionModule$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/session/SessionModule$1;-><init>(Lcom/sec/internal/ims/session/SessionModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 178
    iput-object p2, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 180
    new-instance v0, Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    const/16 v2, 0x20

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->registerListener(Landroid/telephony/PhoneStateListener;)V

    .line 183
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 184
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 186
    const-string v0, "SessionModule"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 187
    return-void

    :array_0
    .array-data 4
        0xb4
        0xb4
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_4
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 108
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/session/SessionModule;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/session/SessionModule;
    .param p1, "x1"    # I

    .line 108
    iput p1, p0, Lcom/sec/internal/ims/session/SessionModule;->callState:I

    return p1
.end method

.method private adjustAcceptTypes(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "acceptTypes"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 597
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 598
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v0, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 600
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_1
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v4

    goto :goto_1

    :sswitch_2
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_1

    :sswitch_3
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    const-string v5, "application/vnd.gsma.encall+xml"

    if-eqz v1, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    goto :goto_2

    .line 613
    :cond_1
    const-string v1, "application/vnd.gsma.sharedsketch+xml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    goto :goto_2

    .line 610
    :cond_2
    const-string v1, "application/vnd.gsma.sharedmap+xml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 611
    goto :goto_2

    .line 606
    :cond_3
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    const-string v1, "application/vnd.gsma.rcs-ft-http+xml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 608
    goto :goto_2

    .line 602
    :cond_4
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 603
    const-string v1, "message/cpim"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 604
    nop

    .line 619
    :goto_2
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68ab1bb3 -> :sswitch_3
        -0x2caa3cb1 -> :sswitch_2
        -0x15cde156 -> :sswitch_1
        0x3f3764c0 -> :sswitch_0
    .end sparse-switch
.end method

.method private adjustAcceptWrappedTypes(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "acceptWrappedTypes"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 624
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 625
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v0, p2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 627
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_1
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_1

    :sswitch_2
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v4

    goto :goto_1

    :sswitch_3
    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    if-eqz v1, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    goto :goto_2

    .line 637
    :cond_1
    goto :goto_2

    .line 635
    :cond_2
    goto :goto_2

    .line 633
    :cond_3
    goto :goto_2

    .line 629
    :cond_4
    const-string v1, "message/imdn+xml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 630
    const-string v1, "application/vnd.gsma.rcs-ft-http+xml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 631
    nop

    .line 642
    :goto_2
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68ab1bb3 -> :sswitch_3
        -0x2caa3cb1 -> :sswitch_2
        -0x15cde156 -> :sswitch_1
        0x3f3764c0 -> :sswitch_0
    .end sparse-switch
.end method

.method private adjustServiceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "serviceId"    # Ljava/lang/String;

    .line 567
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "gsma.sharedsketch"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_1
    const-string v0, "gsma.callcomposer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v0, "gsma.sharedmap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_3
    const-string v0, "gsma.callunanswered"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    .line 577
    return-object p1

    .line 575
    :cond_1
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    return-object v0

    .line 573
    :cond_2
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    return-object v0

    .line 571
    :cond_3
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    return-object v0

    .line 569
    :cond_4
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x824ef82 -> :sswitch_3
        0x3d50e5e9 -> :sswitch_2
        0x585bc92c -> :sswitch_1
        0x73f9a3ff -> :sswitch_0
    .end sparse-switch
.end method

.method private adjustServiceId2(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "serviceId"    # Ljava/lang/String;

    .line 582
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_2
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_3
    const-string v0, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    .line 592
    return-object p1

    .line 590
    :cond_1
    const-string v0, "gsma.callunanswered"

    return-object v0

    .line 588
    :cond_2
    const-string v0, "gsma.sharedsketch"

    return-object v0

    .line 586
    :cond_3
    const-string v0, "gsma.sharedmap"

    return-object v0

    .line 584
    :cond_4
    const-string v0, "gsma.callcomposer"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68ab1bb3 -> :sswitch_3
        -0x2caa3cb1 -> :sswitch_2
        -0x15cde156 -> :sswitch_1
        0x3f3764c0 -> :sswitch_0
    .end sparse-switch
.end method

.method private buildServiceConfig(Ljava/lang/String;)V
    .locals 0
    .param p1, "serviceID"    # Ljava/lang/String;

    .line 710
    return-void
.end method

.method private createIncomingImSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)Lcom/sec/internal/ims/im/ImSession;
    .locals 7
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 672
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 673
    .local v0, "mInitiator":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 675
    new-instance v1, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v1}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    .line 676
    .local v1, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 677
    invoke-virtual {v2, p0}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 678
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 679
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 680
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 681
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    new-instance v3, Ljava/util/HashSet;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRecipients:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mPreferredLineUri:Lcom/sec/ims/util/ImsUri;

    iget-object v5, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 682
    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 684
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    .line 685
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->sdpContentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    .line 686
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 687
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->rawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 688
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->sessionType(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 689
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 690
    invoke-virtual {v2, p0}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mServiceId:Ljava/lang/String;

    .line 691
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->serviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 692
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 694
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    return-object v2
.end method

.method private createOutgoingMessage(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[BLjava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 5
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "contents"    # [B
    .param p4, "contentType"    # Ljava/lang/String;

    .line 528
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    .line 529
    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 530
    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 531
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 532
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 533
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 534
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 535
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 536
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    new-instance v1, Ljava/lang/String;

    .line 537
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p3, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 538
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateImdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    new-instance v1, Ljava/util/HashSet;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 540
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 539
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 541
    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 542
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 543
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 544
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 545
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 546
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 547
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0

    .line 549
    .local v0, "msg":Lcom/sec/internal/ims/im/ImMessage;
    return-object v0
.end method

.method private createOutgoingSession(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/List;Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession;
    .locals 5
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "serviceId"    # Ljava/lang/String;
    .param p3, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .line 647
    .local p4, "acceptTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p5, "acceptWrappedTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 648
    .local v0, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 649
    new-instance v1, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v1}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    .line 650
    .local v1, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 651
    invoke-virtual {v2, p0}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 652
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 653
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 654
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 655
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 656
    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v3, p1, v4}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 657
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 658
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 659
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 660
    invoke-virtual {v2, p0}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 661
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/im/ImSession$Builder;->serviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 662
    invoke-virtual {v2, p4}, Lcom/sec/internal/ims/im/ImSession$Builder;->acceptTypes(Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 663
    invoke-virtual {v2, p5}, Lcom/sec/internal/ims/im/ImSession$Builder;->acceptWrappedTypes(Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v2

    .line 664
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 666
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    return-object v2
.end method

.method private getActiveCall(Lcom/sec/ims/util/ImsUri;)Z
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1387
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 1388
    .local v1, "callUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1389
    const/4 v0, 0x1

    return v0

    .line 1391
    .end local v1    # "callUri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    goto :goto_0

    .line 1392
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static getInactivityTimeout()J
    .locals 2

    .line 195
    sget-wide v0, Lcom/sec/internal/ims/session/SessionModule;->mInactivityTimeout:J

    return-wide v0
.end method

.method static synthetic lambda$updateConfig$0(Lcom/sec/ims/settings/ImsProfile;)Ljava/lang/Boolean;
    .locals 1
    .param p0, "p"    # Lcom/sec/ims/settings/ImsProfile;

    .line 960
    const-string v0, "im"

    invoke-virtual {p0, v0}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 961
    const-string/jumbo v0, "slm"

    invoke-virtual {p0, v0}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 960
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private onIncomingMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V
    .locals 8
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 1050
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onIncomingMessageReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1052
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mChatId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1053
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onIncomingMessageReceived: mChatId is null."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1054
    return-void

    .line 1056
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 1057
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v0, :cond_1

    .line 1058
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onIncomingMessageReceived: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1059
    return-void

    .line 1062
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/session/IMessagingSessionListener;

    .line 1063
    .local v2, "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    invoke-interface {v2, v0, v3, v4}, Lcom/sec/internal/ims/session/IMessagingSessionListener;->onMessageReceived(Lcom/sec/internal/ims/im/ImSession;[BLjava/lang/String;)V

    .line 1065
    .end local v2    # "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    goto :goto_0

    .line 1067
    :cond_2
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v1

    .line 1068
    .local v1, "phoneId":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    .line 1069
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    .line 1071
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v3, v1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/session/SessionModule;->storeDRCSInfoToImsLogAgent(ILcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 1072
    return-void
.end method

.method private onIncomingSessionReceived(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)V
    .locals 7
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 974
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onIncomingSessionReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 978
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mServiceId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 979
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->createIncomingImSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    .line 980
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mServiceId:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->adjustServiceId2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 982
    .local v1, "si":Ljava/lang/String;
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mInitiator:Lcom/sec/ims/util/ImsUri;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/session/SessionModule;->getActiveCall(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    .line 983
    .local v2, "activeCall":Z
    sget-object v3, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getActiveCall result = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    if-nez v2, :cond_1

    .line 986
    const-string v3, "gsma.sharedmap"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "gsma.sharedsketch"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 987
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Call State :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/sec/internal/ims/session/SessionModule;->callState:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "ServiceID: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImSession;->processIncomingSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)V

    .line 989
    const/4 v3, 0x6

    invoke-virtual {p0, v3, v0}, Lcom/sec/internal/ims/session/SessionModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/session/SessionModule;->sendMessage(Landroid/os/Message;)Z

    .line 990
    return-void

    .line 993
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/session/IMessagingSessionListener;

    .line 994
    .local v4, "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "com.gsma.services.rcs/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v0, v5}, Lcom/sec/internal/ims/session/IMessagingSessionListener;->onIncomingSessionInvited(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 995
    .end local v4    # "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    goto :goto_0

    .line 996
    :cond_2
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImSession;->processIncomingSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)V

    .line 999
    .end local v0    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v1    # "si":Ljava/lang/String;
    .end local v2    # "activeCall":Z
    :cond_3
    return-void
.end method

.method private onRejectSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 1075
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRejectSession"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->rejectSession()V

    .line 1077
    return-void
.end method

.method private onSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 1014
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSessionClosed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1016
    const/4 v0, 0x0

    .line 1018
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mChatId:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 1019
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->getImSessionByRawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    goto :goto_0

    .line 1021
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 1024
    :goto_0
    if-nez v0, :cond_1

    .line 1025
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onSessionClosed: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    return-void

    .line 1029
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    .line 1030
    .local v1, "error":Lcom/sec/internal/ims/im/ImError;
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_3

    .line 1033
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSessionClosed: Session closed by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1034
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 1037
    :cond_3
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImSession;->receiveSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 1038
    return-void
.end method

.method private onSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V
    .locals 3
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    .line 1002
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSessionEstablished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 1005
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v0, :cond_0

    .line 1006
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onSessionEstablished: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1007
    return-void

    .line 1010
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImSession;->receiveSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V

    .line 1011
    return-void
.end method

.method private sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "orst"    # Ljava/lang/String;
    .param p3, "cause"    # Ljava/lang/String;

    .line 1507
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z

    move-result v0

    return v0
.end method

.method private sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z
    .locals 16
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "orst"    # Ljava/lang/String;
    .param p3, "cause"    # Ljava/lang/String;
    .param p4, "resultType"    # Lcom/sec/internal/ims/im/event/Result$Type;
    .param p5, "statusCode"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 1512
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v1, "MSIZ"

    iget-object v0, v7, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/sec/internal/ims/im/ImSession;

    .line 1513
    .local v10, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getOwnIMSI()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v0

    .line 1514
    .local v0, "phoneId":I
    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 1515
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    move v11, v0

    goto :goto_0

    .line 1514
    :cond_0
    move v11, v0

    .line 1517
    .end local v0    # "phoneId":I
    .local v11, "phoneId":I
    :goto_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v12, v0

    .line 1518
    .local v12, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "ORST"

    invoke-interface {v12, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1519
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const-string v4, "1"

    const-string v5, "MDIR"

    const-string v6, "0"

    if-ne v0, v3, :cond_1

    .line 1520
    invoke-interface {v12, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1521
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v3, :cond_2

    .line 1522
    invoke-interface {v12, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1524
    :cond_2
    :goto_1
    const-string v0, "MTYP"

    const-string v3, "EC"

    invoke-interface {v12, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1525
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MCID"

    invoke-interface {v12, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1526
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MIID"

    invoke-interface {v12, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1528
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v0

    const-string v3, "UTF-8"

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 1529
    .local v0, "utf8Bytes":[B
    array-length v3, v0

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v12, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1534
    nop

    .end local v0    # "utf8Bytes":[B
    goto :goto_2

    .line 1532
    :catch_0
    move-exception v0

    .line 1533
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-interface {v12, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 1530
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v0

    .line 1531
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    const-string v3, "-1"

    invoke-interface {v12, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1534
    .end local v0    # "e":Ljava/io/UnsupportedEncodingException;
    nop

    .line 1535
    :goto_2
    const-string v1, "-1"

    .line 1537
    .local v1, "regiRat":Ljava/lang/String;
    :try_start_1
    invoke-virtual {v7, v11}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_2

    move-object v1, v0

    .line 1540
    goto :goto_3

    .line 1538
    :catch_2
    move-exception v0

    .line 1539
    .local v0, "e":Ljava/lang/NullPointerException;
    sget-object v3, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "sendRCSMInfoToHQM: NullPointerException e = "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 1541
    .end local v1    # "regiRat":Ljava/lang/String;
    .local v0, "regiRat":Ljava/lang/String;
    :goto_3
    nop

    .line 1542
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/session/SessionModule;->isWifiConnected()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_WIFI"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_3
    move-object v1, v0

    .line 1541
    :goto_4
    const-string v3, "MRAT"

    invoke-interface {v12, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1543
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, 0x5

    const/4 v5, 0x4

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    packed-switch v1, :pswitch_data_0

    :cond_4
    goto :goto_5

    :pswitch_0
    const-string v1, "5"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v3

    goto :goto_5

    :pswitch_1
    const-string v1, "4"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v5

    goto :goto_5

    :pswitch_2
    const-string v1, "3"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v13

    goto :goto_5

    :pswitch_3
    const-string v1, "2"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v14

    goto :goto_5

    :pswitch_4
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v15

    goto :goto_5

    :pswitch_5
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v2, 0x0

    :goto_5
    if-eqz v2, :cond_a

    if-eq v2, v15, :cond_9

    if-eq v2, v14, :cond_8

    const-string v1, "ITER"

    if-eq v2, v13, :cond_7

    if-eq v2, v5, :cond_6

    if-eq v2, v3, :cond_5

    .line 1562
    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 1559
    :cond_5
    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1560
    goto :goto_6

    .line 1556
    :cond_6
    const-string v1, "HTTP"

    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1557
    goto :goto_6

    .line 1553
    :cond_7
    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1554
    goto :goto_6

    .line 1550
    :cond_8
    const-string v1, "MSRP"

    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1551
    goto :goto_6

    .line 1547
    :cond_9
    const-string v1, "SIPR"

    invoke-interface {v12, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1548
    goto :goto_6

    .line 1545
    :cond_a
    nop

    .line 1565
    :goto_6
    if-eqz p5, :cond_b

    .line 1566
    invoke-virtual/range {p5 .. p5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SRSC"

    invoke-interface {v12, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1568
    :cond_b
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    move-object/from16 v1, p0

    move v2, v11

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/session/SessionModule;->storeDRCSInfoToImsLogAgent(ILcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 1569
    iget-object v1, v7, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    const-string v2, "RCSM"

    invoke-static {v1, v2, v11, v12}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v1

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static setInactivityTimeout(J)V
    .locals 3
    .param p0, "inactivityTimeout"    # J

    .line 199
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->NAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "set InactivityTimeout=: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    sput-wide p0, Lcom/sec/internal/ims/session/SessionModule;->mInactivityTimeout:J

    .line 202
    return-void
.end method

.method private storeDRCSInfoToImsLogAgent(ILcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V
    .locals 10
    .param p1, "phoneId"    # I
    .param p2, "imDirection"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "orst"    # Ljava/lang/String;
    .param p4, "resultType"    # Lcom/sec/internal/ims/im/event/Result$Type;
    .param p5, "statusCode"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 1452
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1453
    .local v0, "values":Landroid/content/ContentValues;
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "send_mode"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1454
    const-string/jumbo v3, "overwrite_mode"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1455
    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v3, :cond_7

    .line 1456
    const/4 v3, -0x1

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x2

    packed-switch v4, :pswitch_data_0

    :cond_0
    goto :goto_0

    :pswitch_0
    const-string v4, "5"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v6

    goto :goto_0

    :pswitch_1
    const-string v4, "4"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v5

    goto :goto_0

    :pswitch_2
    const-string v4, "3"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v7

    goto :goto_0

    :pswitch_3
    const-string v4, "2"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v8

    goto :goto_0

    :pswitch_4
    const-string v4, "1"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v3, v1

    goto :goto_0

    :pswitch_5
    const-string v4, "0"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_6

    const-string v4, "ROFN"

    const-string v9, "RCOF"

    if-eq v3, v1, :cond_5

    if-eq v3, v8, :cond_5

    if-eq v3, v5, :cond_5

    const-string v5, "ROFT"

    if-eq v3, v7, :cond_4

    if-eq v3, v6, :cond_1

    goto :goto_2

    .line 1472
    :cond_1
    invoke-virtual {v0, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1473
    sget-object v3, Lcom/sec/internal/ims/session/SessionModule$2;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    if-eqz p4, :cond_2

    move-object v9, p4

    goto :goto_1

    :cond_2
    sget-object v9, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    :goto_1
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v9

    aget v3, v3, v9

    if-eq v3, v1, :cond_3

    if-eq v3, v8, :cond_3

    if-eq v3, v7, :cond_3

    if-eq v3, v6, :cond_3

    const/4 v1, 0x6

    if-eq v3, v1, :cond_3

    const/4 v1, 0x7

    if-eq v3, v1, :cond_3

    .line 1490
    invoke-virtual {v0, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1491
    goto :goto_2

    .line 1480
    :cond_3
    invoke-virtual {v0, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1481
    goto :goto_2

    .line 1468
    :cond_4
    invoke-virtual {v0, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1469
    invoke-virtual {v0, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1470
    goto :goto_2

    .line 1464
    :cond_5
    invoke-virtual {v0, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1465
    invoke-virtual {v0, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1466
    goto :goto_2

    .line 1458
    :cond_6
    const-string v1, "RCOS"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1459
    const-string v1, "REOS"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1460
    nop

    .line 1497
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne p5, v1, :cond_8

    .line 1498
    const-string v1, "SMFB"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 1500
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v1, :cond_8

    .line 1501
    const-string v1, "RCMT"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1503
    :cond_8
    :goto_3
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    const-string v2, "DRCS"

    invoke-static {p1, v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 1504
    return-void

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateConfig(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 955
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->updateFeatures(I)V

    .line 956
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo()V

    .line 958
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->CHAT:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    .line 959
    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 960
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/session/-$$Lambda$SessionModule$jV5bIdfJwRP18r9SdDvmIYf6Up4;->INSTANCE:Lcom/sec/internal/ims/session/-$$Lambda$SessionModule$jV5bIdfJwRP18r9SdDvmIYf6Up4;

    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    .line 961
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 960
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 962
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "profile is null, return !!!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    return-void

    .line 965
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v1

    .line 966
    .local v1, "rcsProfile":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "rcsProfile = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 970
    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 971
    return-void
.end method

.method private updateFeatures(I)V
    .locals 10
    .param p1, "phoneId"    # I

    .line 1396
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1397
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "rcs"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 1399
    .local v0, "isRcsEnabled":Z
    :goto_0
    const-wide/16 v4, 0x0

    if-nez v0, :cond_1

    .line 1400
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateFeatures: RCS is disabled, return"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1401
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aput-wide v4, v1, p1

    .line 1402
    return-void

    .line 1405
    :cond_1
    iget-object v6, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallComposerTimerIdle:[I

    iget-object v7, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1406
    const-string v8, "callComposerTimerIdle"

    invoke-static {v8, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xb4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1405
    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v6, p1

    .line 1407
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updateFeatures: mCallComposerTimerIdle="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallComposerTimerIdle:[I

    aget v7, v7, p1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1409
    iget-object v6, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1410
    const-string v7, "composerAuth"

    invoke-static {v7, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 1409
    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1411
    .local v6, "val":I
    iget-object v7, p0, Lcom/sec/internal/ims/session/SessionModule;->mComposerAuth:[Z

    if-eq v6, v1, :cond_3

    const/4 v8, 0x3

    if-ne v6, v8, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :cond_3
    :goto_1
    aput-boolean v1, v7, p1

    .line 1412
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: Composer enable :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mComposerAuth:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1414
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedMapAuth:[Z

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1415
    const-string/jumbo v7, "sharedMapAuth"

    invoke-static {v7, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 1414
    invoke-static {v2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v1, p1

    .line 1416
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: SharedMapAuth enable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedMapAuth:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1418
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedSketchAuth:[Z

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1419
    const-string/jumbo v7, "sharedSketchAuth"

    invoke-static {v7, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 1418
    invoke-static {v2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v1, p1

    .line 1420
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: SharedSketchAuth enable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedSketchAuth:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1422
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mPostCallAuth:[Z

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1423
    const-string/jumbo v7, "postCallAuth"

    invoke-static {v7, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 1422
    invoke-static {v2, v7, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    aput-boolean v2, v1, p1

    .line 1424
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: PostCallAuth enable "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mPostCallAuth:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1426
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aput-wide v4, v1, p1

    .line 1428
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mComposerAuth:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_4

    .line 1429
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aget-wide v2, v1, p1

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    or-long/2addr v2, v4

    aput-wide v2, v1, p1

    .line 1430
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1433
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedMapAuth:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_5

    .line 1434
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aget-wide v2, v1, p1

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    or-long/2addr v2, v4

    aput-wide v2, v1, p1

    .line 1435
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1438
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedSketchAuth:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_6

    .line 1439
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aget-wide v2, v1, p1

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    or-long/2addr v2, v4

    aput-wide v2, v1, p1

    .line 1440
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1443
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mPostCallAuth:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_7

    .line 1444
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aget-wide v2, v1, p1

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    or-long/2addr v2, v4

    aput-wide v2, v1, p1

    .line 1445
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1447
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateFeatures: mEnabledFeatures="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mEnabledFeatures:[J

    aget-wide v2, v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1448
    return-void
.end method


# virtual methods
.method public abortSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 511
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isWaitingForCloseTagSendingComplete:Z

    .line 512
    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/session/SessionModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/session/SessionModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 513
    return-void
.end method

.method public addToRevokingMessages(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "imdnMessageId"    # Ljava/lang/String;
    .param p2, "chatId"    # Ljava/lang/String;

    .line 1266
    return-void
.end method

.method public closeSession(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 516
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 518
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v0, :cond_0

    .line 519
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "closeSession: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    return-void

    .line 523
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->closeSession()V

    .line 524
    return-void
.end method

.method public deRegisterApp()V
    .locals 0

    .line 717
    return-void
.end method

.method public getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 1324
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 1279
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getImSessionByRawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession;
    .locals 3
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 1041
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 1042
    .local v1, "s":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->hasImSessionInfo(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1043
    return-object v1

    .line 1045
    .end local v1    # "s":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 1046
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 2

    .line 1252
    iget v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegistrationId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1253
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegistrationId:I

    .line 1254
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1253
    return-object v0

    .line 1256
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMaxMsrpLengthForExtensions()I
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 191
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 190
    const-string v2, "extensionsMaxMSRPSize"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getMessage(I)Lcom/sec/internal/ims/im/MessageBase;
    .locals 1
    .param p1, "id"    # I

    .line 1308
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    return-object v0
.end method

.method public getMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "timestamp"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            "Ljava/lang/Long;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1331
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/im/ImCache;->getMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMessages(Ljava/util/Collection;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 1314
    .local p1, "ids":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMessagingSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 1
    .param p1, "sessionId"    # Ljava/lang/String;

    .line 482
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    return-object v0
.end method

.method public getMessagingSession(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession;
    .locals 3
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 486
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 490
    .local v1, "s":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 491
    return-object v1

    .line 493
    .end local v1    # "s":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 495
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetwork(I)Landroid/net/Network;
    .locals 2
    .param p1, "phoneId"    # I

    .line 1346
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration(I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1347
    .local v0, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1348
    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v1

    return-object v1

    .line 1350
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getOwnUris(ILcom/sec/ims/util/ImsUri;)Ljava/util/Set;
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 1355
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1356
    .local v0, "ownUris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 1357
    .local v1, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    if-eqz v1, :cond_0

    .line 1358
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/NameAddr;

    .line 1359
    .local v3, "addr":Lcom/sec/ims/util/NameAddr;
    iget-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1360
    .end local v3    # "addr":Lcom/sec/ims/util/NameAddr;
    goto :goto_0

    .line 1362
    :cond_0
    return-object v0
.end method

.method public getPendingMessage(I)Lcom/sec/internal/ims/im/MessageBase;
    .locals 1
    .param p1, "id"    # I

    .line 1319
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getPendingMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    return-object v0
.end method

.method public getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1

    .line 1298
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method

.method public getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1
    .param p1, "phoneId"    # I

    .line 1303
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 721
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->sRequiredServices:[Ljava/lang/String;

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 727
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleIntent"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 728
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 908
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 911
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 946
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->updateConfig(I)V

    .line 947
    goto :goto_0

    .line 942
    :pswitch_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isWaitingForCloseTagSendingComplete:Z

    .line 943
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->closeSession(Ljava/lang/String;)V

    .line 944
    goto :goto_0

    .line 938
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->onRejectSession(Lcom/sec/internal/ims/im/ImSession;)V

    .line 939
    goto :goto_0

    .line 928
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 929
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->onIncomingMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V

    .line 930
    goto :goto_0

    .line 923
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 924
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->onSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    .line 925
    goto :goto_0

    .line 918
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 919
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->onSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V

    .line 920
    goto :goto_0

    .line 913
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 914
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->onIncomingSessionReceived(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)V

    .line 915
    nop

    .line 952
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public init()V
    .locals 1

    .line 732
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 733
    const-string v0, "SessionModule init"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 735
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo()V

    .line 736
    return-void
.end method

.method public initiateMessagingSession(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 10
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "acceptTypes"    # [Ljava/lang/String;
    .param p4, "acceptWrappedTypes"    # [Ljava/lang/String;

    .line 554
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->adjustServiceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 555
    .local v6, "si":Ljava/lang/String;
    invoke-direct {p0, v6, p3}, Lcom/sec/internal/ims/session/SessionModule;->adjustAcceptTypes(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 556
    .local v7, "at":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0, v6, p4}, Lcom/sec/internal/ims/session/SessionModule;->adjustAcceptWrappedTypes(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    .line 558
    .local v8, "awt":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v9

    .line 560
    .local v9, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    move-object v0, p0

    move-object v2, v6

    move-object v3, p2

    move-object v4, v7

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/session/SessionModule;->createOutgoingSession(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/List;Ljava/util/List;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    .line 561
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->startSession()V

    .line 562
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 563
    return-object v0
.end method

.method public isServiceActivated(Ljava/lang/String;)Z
    .locals 7
    .param p1, "serviceId"    # Ljava/lang/String;

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isServiceActivated,serviceId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1137
    const-string v0, "gsma"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_6

    .line 1140
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 1141
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    .line 1140
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    .line 1142
    .local v0, "activeNetwork":I
    if-eq v0, v2, :cond_5

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    goto :goto_2

    .line 1150
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    .line 1149
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "easy_mode_switch"

    invoke-static {v3, v4, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_1

    .line 1150
    move v3, v2

    goto :goto_0

    :cond_1
    move v3, v1

    .line 1151
    .local v3, "isEasyMode":Z
    :goto_0
    if-eqz v3, :cond_2

    .line 1152
    const-string v2, "Easymode on, return "

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1153
    return v1

    .line 1156
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mServiceIDsFromMetaData:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1157
    .local v5, "sid":Ljava/lang/String;
    invoke-virtual {v5, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1158
    return v2

    .line 1160
    .end local v5    # "sid":Ljava/lang/String;
    :cond_3
    goto :goto_1

    .line 1162
    .end local v0    # "activeNetwork":I
    .end local v3    # "isEasyMode":Z
    :cond_4
    goto :goto_4

    .line 1144
    .restart local v0    # "activeNetwork":I
    :cond_5
    :goto_2
    const-string v2, "isServiceActivated: current network is 2G, return "

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1145
    return v1

    .line 1163
    .end local v0    # "activeNetwork":I
    :cond_6
    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1164
    .local v0, "icsiServiceId":Ljava/lang/String;
    const-string v3, "callunanswered"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1165
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mPostCallAuth:[Z

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    aget-boolean v1, v1, v2

    return v1

    .line 1166
    :cond_7
    const-string v3, "callcomposer"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1167
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mComposerAuth:[Z

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    aget-boolean v1, v1, v2

    return v1

    .line 1168
    :cond_8
    const-string/jumbo v3, "sharedmap"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1169
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedMapAuth:[Z

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    aget-boolean v1, v1, v2

    return v1

    .line 1170
    :cond_9
    const-string/jumbo v3, "sharedsketch"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1171
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mSharedSketchAuth:[Z

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    aget-boolean v1, v1, v2

    return v1

    .line 1173
    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/session/SessionModule;->mServiceIDsFromMetaData:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1174
    .local v4, "sid":Ljava/lang/String;
    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 1175
    return v2

    .line 1177
    .end local v4    # "sid":Ljava/lang/String;
    :cond_b
    goto :goto_3

    .line 1181
    .end local v0    # "icsiServiceId":Ljava/lang/String;
    :cond_c
    :goto_4
    return v1
.end method

.method public isServiceRegistered()Z
    .locals 1

    .line 744
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isWifiConnected()Z
    .locals 9

    .line 1284
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1285
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    .line 1286
    .local v1, "netInfo":[Landroid/net/Network;
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 1287
    .local v5, "nw":Landroid/net/Network;
    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 1288
    .local v6, "ni":Landroid/net/NetworkInfo;
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getType()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_0

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1289
    sget-object v2, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isWifiConnected: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1290
    return v8

    .line 1286
    .end local v5    # "nw":Landroid/net/Network;
    .end local v6    # "ni":Landroid/net/NetworkInfo;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1293
    :cond_1
    return v3
.end method

.method public log(Ljava/lang/String;)V
    .locals 1
    .param p1, "info"    # Ljava/lang/String;

    .line 748
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->NAME:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    return-void
.end method

.method public needDeRegister(Ljava/lang/String;)Z
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 752
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "needDeRegister "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 753
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    .line 754
    .local v0, "oldApps":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Lcom/sec/internal/ims/session/SessionModule$AppInfo;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo()V

    .line 755
    iget-boolean v1, p0, Lcom/sec/internal/ims/session/SessionModule;->canRegisterExt:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->isServiceRegistered()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 756
    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 757
    const/4 v1, 0x1

    return v1

    .line 760
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public needRegister(Ljava/lang/String;)Z
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 764
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "needRegister "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 765
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    .line 766
    .local v0, "oldApps":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Lcom/sec/internal/ims/session/SessionModule$AppInfo;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo()V

    .line 767
    iget-boolean v1, p0, Lcom/sec/internal/ims/session/SessionModule;->canRegisterExt:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->isServiceRegistered()Z

    move-result v1

    if-nez v1, :cond_0

    .line 768
    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 769
    const/4 v1, 0x1

    return v1

    .line 772
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public onAddParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 329
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onAddParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 323
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onBlockedMessageReceived(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;)V
    .locals 0
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;

    .line 474
    return-void
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 6
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 1367
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    const/4 v0, 0x0

    .line 1368
    .local v0, "nConnectedCalls":I
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1370
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1371
    .local v2, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1372
    add-int/lit8 v0, v0, 0x1

    .line 1373
    iget-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 1374
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v3, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1375
    iget-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1378
    .end local v2    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    goto :goto_0

    .line 1380
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nConnecteCalls = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1381
    if-le v0, v3, :cond_2

    .line 1382
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mCallList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1384
    :cond_2
    return-void
.end method

.method public onChangeGroupAliasFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 382
    return-void
.end method

.method public onChangeGroupAliasSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;

    .line 377
    return-void
.end method

.method public onChangeGroupChatIconFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 372
    return-void
.end method

.method public onChangeGroupChatIconSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;

    .line 367
    return-void
.end method

.method public onChangeGroupChatLeaderFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 351
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onChangeGroupChatLeaderSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 345
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onChangeGroupChatSubjectFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 362
    return-void
.end method

.method public onChangeGroupChatSubjectSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;

    .line 356
    return-void
.end method

.method public onChatClosed(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)V
    .locals 0
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 307
    return-void
.end method

.method public onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;

    .line 312
    return-void
.end method

.method public onChatEstablished(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;

    .line 273
    return-void
.end method

.method public onChatStatusUpdate(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
    .locals 6
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 282
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessionStates:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 284
    .local v0, "oldState":Lcom/sec/internal/ims/im/ImSession$SessionState;
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p2, v1, :cond_1

    .line 285
    iget-boolean v1, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne v0, v1, :cond_0

    .line 286
    sget-object p2, Lcom/sec/internal/ims/im/ImSession$SessionState;->FAILED_MEDIA:Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 287
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onChatStatusUpdate: State is FAILED MEDIA"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/session/IMessagingSessionListener;

    .line 293
    .local v2, "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    sget-object v3, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onChatStatusUpdate: isEnableFailedMedia = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    invoke-interface {v2, p1, p2}, Lcom/sec/internal/ims/session/IMessagingSessionListener;->onStateChanged(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V

    .line 295
    .end local v2    # "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    goto :goto_0

    .line 297
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-ne p2, v1, :cond_3

    .line 298
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessionStates:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 299
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$SessionState;->INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

    if-eq p2, v1, :cond_4

    .line 300
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessionStates:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_4
    :goto_1
    return-void
.end method

.method public onChatSubjectUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSubjectData;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subjectData"    # Lcom/sec/internal/ims/im/ImSubjectData;

    .line 454
    return-void
.end method

.method public onComposingReceived(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V
    .locals 0
    .param p1, "chat"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "eventUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "userAlias"    # Ljava/lang/String;
    .param p4, "isComposing"    # Z
    .param p5, "interval"    # I

    .line 318
    return-void
.end method

.method public onConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 785
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 786
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/session/SessionModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->sendMessage(Landroid/os/Message;)Z

    .line 787
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 777
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 778
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDeregistered "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n errorcode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 779
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegistrationId:I

    .line 780
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 781
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 791
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistering(Lcom/sec/ims/ImsRegistration;)V

    .line 792
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 793
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDeregistering "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 794
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 795
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 797
    .local v1, "chatId":Ljava/lang/String;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->closeSession(Ljava/lang/String;)V

    .line 798
    .end local v1    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 800
    :cond_0
    return-void
.end method

.method public onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 459
    return-void
.end method

.method public onGroupChatLeaderChanged(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "participants"    # Ljava/lang/String;

    .line 428
    return-void
.end method

.method public onGroupChatLeaderInformed(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "participants"    # Ljava/lang/String;

    .line 433
    return-void
.end method

.method public onImErrorReport(Lcom/sec/internal/ims/im/ImError;)V
    .locals 0
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 444
    return-void
.end method

.method public onIncomingMessageProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "msgEvent"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 278
    return-void
.end method

.method public onIncomingSessionProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;Z)V
    .locals 0
    .param p1, "msgevent"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "accepted"    # Z

    .line 439
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/ImMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/ImMessage;

    .line 213
    return-void
.end method

.method public onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "status"    # Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;
    .param p3, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ")V"
        }
    .end annotation

    .line 1275
    .local p2, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    return-void
.end method

.method public onMessageRevokeTimerExpired(Ljava/lang/String;Ljava/util/Collection;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1262
    .local p2, "messageIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    return-void
.end method

.method public onMessageSendResponse(Lcom/sec/internal/ims/im/ImMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/ImMessage;

    .line 208
    return-void
.end method

.method public onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/ImMessage;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/ImMessage;

    .line 241
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 9
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "strategyResponse"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 247
    if-eqz p3, :cond_9

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    if-eq v0, v1, :cond_9

    .line 248
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule$2;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    .line 264
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/Result$Type;->toString()Ljava/lang/String;

    move-result-object v6

    .line 265
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v7

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    :cond_0
    move-object v8, v2

    .line 264
    const-string v5, "5"

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z

    goto/16 :goto_2

    .line 260
    :cond_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/Result$Type;->toString()Ljava/lang/String;

    move-result-object v6

    .line 261
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v7

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    :cond_2
    move-object v8, v2

    .line 260
    const-string v5, "3"

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z

    .line 262
    goto :goto_2

    .line 255
    :cond_3
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getMsrpResponse()Lcom/sec/internal/ims/im/MsrpResponse;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 256
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getMsrpResponse()Lcom/sec/internal/ims/im/MsrpResponse;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/MsrpResponse;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_0

    :cond_4
    move-object v6, v2

    .line 257
    :goto_0
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v7

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    :cond_5
    move-object v8, v2

    .line 255
    const-string v5, "2"

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z

    .line 258
    goto :goto_2

    .line 250
    :cond_6
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 251
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/SipResponse;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_1

    :cond_7
    move-object v6, v2

    .line 252
    :goto_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/event/Result;->getType()Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v7

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    :cond_8
    move-object v8, v2

    .line 250
    const-string v5, "1"

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)Z

    .line 268
    :cond_9
    :goto_2
    return-void
.end method

.method public onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 217
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingSucceeded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    const-string v0, "0"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/ims/session/SessionModule;->sendRCSMInfoToHQM(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;Ljava/lang/String;)Z

    .line 220
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 222
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v0, :cond_0

    .line 223
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onMessageSendingSucceeded: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return-void

    .line 227
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/session/IMessagingSessionListener;

    .line 228
    .local v2, "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    invoke-interface {v2, v0}, Lcom/sec/internal/ims/session/IMessagingSessionListener;->onMessagesFlushed(Lcom/sec/internal/ims/im/ImSession;)V

    .line 229
    .end local v2    # "listener":Lcom/sec/internal/ims/session/IMessagingSessionListener;
    goto :goto_0

    .line 231
    :cond_1
    iget-boolean v1, p0, Lcom/sec/internal/ims/session/SessionModule;->isWaitingForCloseTagSendingComplete:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 232
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onMessageSendingSucceeded : EVENT_CLOSE_SESSION"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->removeMessages(I)V

    .line 234
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/session/SessionModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->sendMessage(Landroid/os/Message;)Z

    .line 236
    :cond_2
    return-void
.end method

.method public onNotifyParticipantsAdded(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation

    .line 406
    .local p2, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    return-void
.end method

.method public onNotifyParticipantsJoined(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation

    .line 412
    .local p2, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    return-void
.end method

.method public onNotifyParticipantsKickedOut(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation

    .line 423
    .local p2, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    return-void
.end method

.method public onNotifyParticipantsLeft(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            "Ljava/util/Date;",
            ">;)V"
        }
    .end annotation

    .line 418
    .local p2, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    return-void
.end method

.method public onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 464
    return-void
.end method

.method public onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 400
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onParticipantsInserted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 388
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onParticipantsUpdated(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 394
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    return-void
.end method

.method public onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 449
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 8
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 804
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 805
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 806
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 808
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 809
    .local v1, "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v1, :cond_0

    .line 810
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->getRegistrationInfoId(Lcom/sec/ims/ImsRegistration;)I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegistrationId:I

    .line 813
    :cond_0
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/session/SessionModule;->isEnableFailedMedia:Z

    .line 815
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getRegisteredImpu()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 816
    .local v3, "impu":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v4, v3, v5}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 818
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    .line 819
    const-string/jumbo v5, "use_sipuri_for_urigenerator"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 820
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/NameAddr;

    .line 821
    .local v5, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v6

    sget-object v7, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v6, v7, :cond_1

    .line 822
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v4

    invoke-virtual {v5}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v4, v6, v7}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/session/SessionModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 823
    goto :goto_1

    .line 825
    .end local v5    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_1
    goto :goto_0

    .line 828
    :cond_2
    :goto_1
    const-string/jumbo v4, "options"

    invoke-virtual {p1, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 829
    const-string v4, "ec"

    invoke-virtual {p1, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 830
    const-string/jumbo v4, "vs"

    invoke-virtual {p1, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 833
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 834
    .local v4, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    if-eqz v4, :cond_3

    .line 835
    invoke-virtual {v4, v2, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSHOnRegi(ZI)V

    .line 838
    .end local v4    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    :cond_3
    return-void
.end method

.method public onRemoveParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 340
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onRemoveParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 334
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onRequestIncomingFtTransferPath()Ljava/lang/String;
    .locals 2

    .line 1337
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1338
    .local v0, "fileDir":Ljava/io/File;
    if-eqz v0, :cond_0

    .line 1339
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1341
    :cond_0
    return-object v1
.end method

.method public onRequestSendMessage(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 469
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 874
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceSwitched: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/session/SessionModule;->updateFeatures(I)V

    .line 876
    return-void
.end method

.method public onSimChanged(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 842
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onSimChanged(I)V

    .line 843
    return-void
.end method

.method public registerApp()V
    .locals 4

    .line 849
    const-string/jumbo v0, "registerApp"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 850
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    if-nez v0, :cond_0

    .line 852
    return-void

    .line 855
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 856
    .local v1, "serviceID":Ljava/lang/String;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/session/SessionModule;->buildServiceConfig(Ljava/lang/String;)V

    .line 857
    .end local v1    # "serviceID":Ljava/lang/String;
    goto :goto_0

    .line 861
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 862
    .restart local v1    # "serviceID":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "register service "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 864
    .end local v1    # "serviceID":Ljava/lang/String;
    goto :goto_1

    .line 869
    :cond_2
    const-string/jumbo v0, "register ext done"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 870
    return-void
.end method

.method public registerMessagingSessionListener(Lcom/sec/internal/ims/session/IMessagingSessionListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/session/IMessagingSessionListener;

    .line 699
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 700
    return-void
.end method

.method public removeFromRevokingMessages(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1270
    .local p1, "imdnIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    return-void
.end method

.method public sendInstantMultimediaMessage(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[BLjava/lang/String;)V
    .locals 2
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "content"    # [B
    .param p4, "contentType"    # Ljava/lang/String;

    .line 1186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendInstantMultimediaMessage,serviceId= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",contact="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",contentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1189
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/session/SessionModule;->getMessagingSession(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    .line 1190
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v0, :cond_0

    .line 1191
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p2, p3, p4}, Lcom/sec/internal/ims/session/SessionModule;->createOutgoingMessage(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[BLjava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v1

    .line 1193
    .local v1, "message":Lcom/sec/internal/ims/im/ImMessage;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1195
    .end local v1    # "message":Lcom/sec/internal/ims/im/ImMessage;
    :cond_0
    return-void
.end method

.method public sendMultimediaMessage(Ljava/lang/String;[BLjava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "contents"    # [B
    .param p3, "contentType"    # Ljava/lang/String;

    .line 499
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mMessagingSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    .line 500
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v0, :cond_0

    .line 501
    sget-object v1, Lcom/sec/internal/ims/session/SessionModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "sendMultimediaMessage: Session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    return-void

    .line 505
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-direct {p0, p1, v1, p2, p3}, Lcom/sec/internal/ims/session/SessionModule;->createOutgoingMessage(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;[BLjava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v1

    .line 507
    .local v1, "msg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 508
    return-void
.end method

.method public setLegacyLatching(Lcom/sec/ims/util/ImsUri;ZLjava/lang/String;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "b"    # Z
    .param p3, "imsi"    # Ljava/lang/String;

    .line 479
    return-void
.end method

.method public start()V
    .locals 3

    .line 880
    invoke-virtual {p0}, Lcom/sec/internal/ims/session/SessionModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 881
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 882
    const-string v0, "SessionModule start"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->registerForImIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 885
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    const/4 v1, 0x2

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->registerForImSessionEstablished(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 886
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    const/4 v1, 0x3

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->registerForImSessionClosed(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    const/4 v1, 0x4

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->registerForImIncomingMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 888
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    const/4 v1, 0x5

    invoke-interface {v0, p0, v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->registerForMessageFailed(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 890
    :cond_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 894
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 896
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mRegisteredServices:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 898
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/IImServiceInterface;->unregisterForImIncomingSession(Landroid/os/Handler;)V

    .line 899
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/IImServiceInterface;->unregisterForImSessionEstablished(Landroid/os/Handler;)V

    .line 900
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/IImServiceInterface;->unregisterForImSessionClosed(Landroid/os/Handler;)V

    .line 901
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/IImServiceInterface;->unregisterForImIncomingMessage(Landroid/os/Handler;)V

    .line 902
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mImService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/IImServiceInterface;->unregisterForMessageFailed(Landroid/os/Handler;)V

    .line 903
    const-string v0, "SessionModule stop"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 904
    return-void
.end method

.method public updateAppInfo()V
    .locals 1

    .line 1083
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->canRegisterExt:Z

    .line 1084
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 1085
    iget-object v0, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1086
    const-string v0, "com.gsma.services.rcs.extension.action.NEW_MESSAGING_SESSION"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo(Ljava/lang/String;)V

    .line 1087
    const-string v0, "com.gsma.services.rcs.extension.action.NEW_STREAMING_SESSION"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/session/SessionModule;->updateAppInfo(Ljava/lang/String;)V

    .line 1088
    sget-object v0, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1089
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/session/SessionModule;->canRegisterExt:Z

    .line 1091
    :cond_0
    return-void
.end method

.method public updateAppInfo(Ljava/lang/String;)V
    .locals 14
    .param p1, "type"    # Ljava/lang/String;

    .line 1094
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1095
    .local v0, "in":Landroid/content/Intent;
    const-string v1, "com.gsma.services.rcs/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1096
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1097
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1098
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1099
    iget-object v1, p0, Lcom/sec/internal/ims/session/SessionModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x40

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 1101
    .local v1, "lsr":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_4

    .line 1102
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 1103
    .local v3, "ri":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1104
    .local v4, "applicationName":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "new app name = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1105
    const/4 v5, 0x0

    .line 1106
    .local v5, "app":Lcom/sec/internal/ims/session/SessionModule$AppInfo;
    sget-object v6, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    monitor-enter v6

    .line 1107
    :try_start_0
    sget-object v7, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v7, v4}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1108
    sget-object v7, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->ALL:Ljava/util/Hashtable;

    invoke-virtual {v7, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/session/SessionModule$AppInfo;

    move-object v5, v7

    goto :goto_1

    .line 1110
    :cond_0
    new-instance v7, Lcom/sec/internal/ims/session/SessionModule$AppInfo;

    invoke-direct {v7, v4}, Lcom/sec/internal/ims/session/SessionModule$AppInfo;-><init>(Ljava/lang/String;)V

    move-object v5, v7

    .line 1112
    :goto_1
    iget-object v7, v3, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    if-eqz v7, :cond_3

    .line 1113
    iget-object v7, v3, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v7}, Landroid/content/IntentFilter;->countDataTypes()I

    move-result v7

    .line 1114
    .local v7, "count":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1115
    .local v8, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    if-ge v9, v7, :cond_2

    .line 1116
    iget-object v10, v3, Landroid/content/pm/ResolveInfo;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v10, v9}, Landroid/content/IntentFilter;->getDataType(I)Ljava/lang/String;

    move-result-object v10

    .line 1117
    .local v10, "dataType":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "data type = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p0, v11}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1118
    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 1119
    .local v11, "extType":Ljava/lang/String;
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1120
    iget-object v12, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1

    .line 1121
    iget-object v12, p0, Lcom/sec/internal/ims/session/SessionModule;->mIariTypes:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1122
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "add type = "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0, v12}, Lcom/sec/internal/ims/session/SessionModule;->log(Ljava/lang/String;)V

    .line 1115
    .end local v10    # "dataType":Ljava/lang/String;
    .end local v11    # "extType":Ljava/lang/String;
    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 1125
    .end local v9    # "i":I
    :cond_2
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    if-lez v9, :cond_3

    .line 1126
    invoke-virtual {v5, p1, v8}, Lcom/sec/internal/ims/session/SessionModule$AppInfo;->addType(Ljava/lang/String;Ljava/util/List;)V

    .line 1129
    .end local v7    # "count":I
    .end local v8    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    monitor-exit v6

    .line 1130
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "applicationName":Ljava/lang/String;
    .end local v5    # "app":Lcom/sec/internal/ims/session/SessionModule$AppInfo;
    goto/16 :goto_0

    .line 1129
    .restart local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .restart local v4    # "applicationName":Ljava/lang/String;
    .restart local v5    # "app":Lcom/sec/internal/ims/session/SessionModule$AppInfo;
    :catchall_0
    move-exception v2

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 1132
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "applicationName":Ljava/lang/String;
    .end local v5    # "app":Lcom/sec/internal/ims/session/SessionModule$AppInfo;
    :cond_4
    return-void
.end method
