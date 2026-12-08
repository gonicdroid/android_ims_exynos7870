.class public Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;
.super Lcom/gsma/services/rcs/chat/IChatServiceConfiguration$Stub;
.source "ChatServiceConfigurationImpl.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mImConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/im/ImConfig;)V
    .locals 1
    .param p1, "imConfig"    # Lcom/sec/internal/ims/im/ImConfig;

    .line 20
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IChatServiceConfiguration$Stub;-><init>()V

    .line 14
    const-class v0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    .line 18
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 21
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 22
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 23
    return-void
.end method


# virtual methods
.method public getChatTimeout()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getChatTimeout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 30
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getTimerIdle()I

    .line 32
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getGeolocExpirationTime()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGeolocExpirationTime()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    const/16 v0, 0x708

    return v0
.end method

.method public getGeolocLabelMaxLength()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGeolocLabelMaxLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    const/16 v0, 0xc8

    return v0
.end method

.method public getGroupChatMaxParticipants()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGroupChatMaxParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxAdhocGroupSize()I

    .line 56
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getGroupChatMessageMaxLength()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGroupChatMessageMaxLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSize1ToM()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 66
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getGroupChatMinParticipants()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGroupChatMinParticipants()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    const/4 v0, 0x3

    return v0
.end method

.method public getGroupChatSubjectMaxLength()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGroupChatSubjectMaxLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const/16 v0, 0x64

    return v0
.end method

.method public getIsComposingTimeout()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getIsComposingTimeout()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const/16 v0, 0x14

    return v0
.end method

.method public getOneToOneChatMessageMaxLength()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getOneToOneChatMessageMaxLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSize1To1()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 97
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isChatSf()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isChatSf()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 105
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isImCapAlwaysOn()Z

    .line 107
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isChatWarnSF()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mImConfig()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isImWarnSf()Z

    .line 117
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isGroupChatSupported()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isGroupChatSupported()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getGroupChatEnabled()Z

    .line 127
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isRespondToDisplayReportsEnabled()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isRespondToDisplayReportsEnabled()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    sget-object v0, Lcom/sec/internal/tapi/service/defaultconst/ImDefaultConst;->DEFAULT_CHAT_RESPOND_TO_DISPLAY_REPORTS:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 135
    .local v0, "bRespondDisplay":Z
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_0

    .line 136
    nop

    .line 138
    const-string v2, "ChatRespondToDisplayReports"

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 140
    :cond_0
    return v0
.end method

.method public isSmsFallback()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isSmsFallback()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->mImConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isSmsFallbackAuth()Z

    .line 150
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setRespondToDisplayReports(Z)V
    .locals 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setRespondToDisplayReports() enable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v0, :cond_0

    .line 158
    const-string v1, "ChatRespondToDisplayReports"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 160
    :cond_0
    return-void
.end method
