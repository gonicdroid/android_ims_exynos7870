.class Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;
.super Ljava/lang/Object;
.source "OMAPollingScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReSyncParam"
.end annotation


# static fields
.field private static mChannelResUrl:Ljava/lang/String;

.field private static mChannelURL:Ljava/lang/String;

.field private static mNotifyURL:Ljava/lang/String;

.field private static mRestartToken:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mNotifyURL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mRestartToken:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelURL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelResUrl:Ljava/lang/String;

    return-object v0
.end method

.method public static update()V
    .locals 4

    .line 78
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    .line 79
    .local v0, "preference":Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMASSubscriptionRestartToken()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mRestartToken:Ljava/lang/String;

    .line 80
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReSyncParam: mRestartToken:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mRestartToken:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMACallBackURL()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mNotifyURL:Ljava/lang/String;

    .line 83
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReSyncParam: mNotifyURL:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mNotifyURL:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMAChannelURL()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelURL:Ljava/lang/String;

    .line 86
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReSyncParam: mChannelURL:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelURL:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getOMASubscriptionResUrl()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelResUrl:Ljava/lang/String;

    .line 89
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReSyncParam: mChannelResUrl:: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/polling/OMAPollingScheduler$ReSyncParam;->mChannelResUrl:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-void
.end method
