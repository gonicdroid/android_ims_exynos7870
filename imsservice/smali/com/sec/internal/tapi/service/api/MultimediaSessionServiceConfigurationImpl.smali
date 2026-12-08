.class public Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;
.super Lcom/gsma/services/rcs/extension/IMultimediaSessionServiceConfiguration$Stub;
.source "MultimediaSessionServiceConfigurationImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static multimediaSessionServiceConfigurationImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;


# instance fields
.field private mSessionModule:Lcom/sec/internal/ims/session/SessionModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    .line 32
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    .line 34
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->multimediaSessionServiceConfigurationImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    return-void
.end method

.method private constructor <init>(Lcom/sec/internal/ims/session/SessionModule;)V
    .locals 0
    .param p1, "sessionModule"    # Lcom/sec/internal/ims/session/SessionModule;

    .line 40
    invoke-direct {p0}, Lcom/gsma/services/rcs/extension/IMultimediaSessionServiceConfiguration$Stub;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    .line 42
    return-void
.end method

.method public static getInstance(Lcom/sec/internal/ims/session/SessionModule;)Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;
    .locals 1
    .param p0, "sessionModule"    # Lcom/sec/internal/ims/session/SessionModule;

    .line 46
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->multimediaSessionServiceConfigurationImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    invoke-direct {v0, p0}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;-><init>(Lcom/sec/internal/ims/session/SessionModule;)V

    sput-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->multimediaSessionServiceConfigurationImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    .line 50
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->multimediaSessionServiceConfigurationImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;

    return-object v0
.end method


# virtual methods
.method public getInactivityTimeout()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 66
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getInactivityTimeout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-static {}, Lcom/sec/internal/ims/session/SessionModule;->getInactivityTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMessageMaxLength()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMessageMaxLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/session/SessionModule;->getMaxMsrpLengthForExtensions()I

    move-result v0

    return v0
.end method

.method public getMessagingSessionInactivityTimeout(Ljava/lang/String;)J
    .locals 2
    .param p1, "serviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 72
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMessagingSessionInactivityTimeout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    invoke-static {}, Lcom/sec/internal/ims/session/SessionModule;->getInactivityTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method public isServiceActivated(Ljava/lang/String;)Z
    .locals 3
    .param p1, "serviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 56
    sget-object v0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : isServiceActivated,serviceId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceConfigurationImpl;->mSessionModule:Lcom/sec/internal/ims/session/SessionModule;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/session/SessionModule;->isServiceActivated(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 60
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
