.class public Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;
.super Lcom/gsma/services/rcs/filetransfer/IFileTransferServiceConfiguration$Stub;
.source "FileTransferServiceConfigurationImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    .line 28
    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/im/ImConfig;)V
    .locals 1
    .param p1, "config"    # Lcom/sec/internal/ims/im/ImConfig;

    .line 38
    invoke-direct {p0}, Lcom/gsma/services/rcs/filetransfer/IFileTransferServiceConfiguration$Stub;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 33
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 39
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 40
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    .line 41
    return-void
.end method


# virtual methods
.method public getImageResizeOption()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 73
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getImageResizeOption()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    sget-object v0, Lcom/sec/internal/tapi/service/defaultconst/FileTransferDefaultConst;->DEFALUT_IMAGERESIZEOPTION:Lcom/gsma/services/rcs/filetransfer/FileTransferServiceConfiguration$ImageResizeOption;

    .line 75
    .local v0, "imageResizeOption":Lcom/gsma/services/rcs/filetransfer/FileTransferServiceConfiguration$ImageResizeOption;
    sget-object v1, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : getImageResizeOption()=="

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_0

    .line 77
    const-string v2, "ImageResizeOption"

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 78
    .local v1, "mValue":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "start : getImageResizeOption() mValue:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 80
    .local v2, "value":I
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "start : getImageResizeOption() value:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-static {v2}, Lcom/gsma/services/rcs/filetransfer/FileTransferServiceConfiguration$ImageResizeOption;->valueOf(I)Lcom/gsma/services/rcs/filetransfer/FileTransferServiceConfiguration$ImageResizeOption;

    move-result-object v0

    .line 82
    sget-object v3, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "start : getImageResizeOption() imageResizeOption="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    .end local v1    # "mValue":Ljava/lang/String;
    .end local v2    # "value":I
    :cond_0
    invoke-virtual {v0}, Lcom/gsma/services/rcs/filetransfer/FileTransferServiceConfiguration$ImageResizeOption;->toInt()I

    move-result v1

    .line 86
    .local v1, "vv":I
    sget-object v2, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "start : getImageResizeOption() vv="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    return v1
.end method

.method public getMaxAudioMessageLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 170
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMaxAudioMessageLength()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    const-wide/16 v0, 0x258

    return-wide v0
.end method

.method public getMaxFileTransfers()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 93
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMaxFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    const/16 v0, 0xa

    return v0
.end method

.method public getMaxSize()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 100
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getMaxSize()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getMaxSizeFileTr()J

    move-result-wide v0

    return-wide v0

    .line 104
    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getWarnSize()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 110
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getWarnSize()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getFtWarnSize()J

    move-result-wide v0

    return-wide v0

    .line 114
    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public isAutoAcceptEnabled()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAutoAcceptEnabled()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const/4 v0, 0x0

    .line 122
    .local v0, "bAutoAccept":Z
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_0

    .line 123
    nop

    .line 124
    const-string v2, "AutoAcceptFileTransfer"

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 126
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v1, :cond_1

    .line 127
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isFtAutAccept()Z

    move-result v0

    .line 129
    :cond_1
    return v0
.end method

.method public isAutoAcceptInRoamingEnabled()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAutoAcceptInRoamingEnabled()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const/4 v0, 0x0

    .line 137
    .local v0, "bAutoAcceptInRoaming":Z
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_0

    .line 138
    nop

    .line 139
    const-string v2, "AutoAcceptFtInRoaming"

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 141
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    if-eqz v1, :cond_1

    .line 142
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isFtAutAccept()Z

    move-result v0

    .line 144
    :cond_1
    return v0
.end method

.method public isAutoAcceptModeChangeable()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 150
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isAutoAcceptModeChangeable()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    const/4 v0, 0x0

    .line 153
    .local v0, "bAutoAcceptModeChangeable":Z
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v1, :cond_0

    .line 154
    nop

    .line 155
    const-string v2, "AutoAcceptFtChangeable"

    invoke-virtual {v1, v2}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->readParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 154
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 157
    :cond_0
    return v0
.end method

.method public isGroupFileTransferSupported()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 163
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : isGroupFileTransferSupported()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    const/4 v0, 0x1

    return v0
.end method

.method public setAutoAccept(Z)V
    .locals 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 46
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : setAutoAccept()rcsSetting:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v0, :cond_0

    .line 48
    const-string v1, "AutoAcceptFileTransfer"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 50
    :cond_0
    return-void
.end method

.method public setAutoAcceptInRoaming(Z)V
    .locals 2
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 55
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : setAutoAcceptInRoaming()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v0, :cond_0

    .line 57
    const-string v1, "AutoAcceptFtInRoaming"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 59
    :cond_0
    return-void
.end method

.method public setImageResizeOption(I)V
    .locals 3
    .param p1, "option"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 64
    sget-object v0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : setImageResizeOption()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/FileTransferServiceConfigurationImpl;->rcsSetting:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    if-eqz v0, :cond_0

    .line 66
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImageResizeOption"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeParameter(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :cond_0
    return-void
.end method
