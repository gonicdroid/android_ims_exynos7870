.class public Lcom/sec/internal/tapi/service/api/TapiServiceManager;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "TapiServiceManager.java"


# static fields
.field private static mCapabilityServiceImpl:Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

.field private static mChatServiceImpl:Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

.field private static mContactServiceImpl:Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

.field private static mFileTransferingServiceImpl:Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

.field private static mFileUploadServiceImpl:Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

.field private static mGeolocSharingServiceImpl:Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

.field private static mHistoryLogServiceImpl:Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

.field private static mImageSharingServiceImpl:Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

.field private static mMultimediaSessionServiceImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

.field private static mVideoSharingServiceImpl:Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mChatServiceImpl:Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    .line 36
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileTransferingServiceImpl:Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    .line 38
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileUploadServiceImpl:Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    .line 40
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mImageSharingServiceImpl:Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    .line 42
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mGeolocSharingServiceImpl:Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    .line 44
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mVideoSharingServiceImpl:Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    .line 46
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContactServiceImpl:Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    .line 48
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mCapabilityServiceImpl:Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    .line 50
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mMultimediaSessionServiceImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    .line 52
    sput-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mHistoryLogServiceImpl:Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 30
    const-class v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "create TapiServiceManager"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    iput-object p2, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    .line 58
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->createTapiServices()V

    .line 61
    return-void
.end method

.method public static getCapService()Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;
    .locals 1

    .line 249
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mCapabilityServiceImpl:Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    return-object v0
.end method

.method public static getChatService()Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .locals 1

    .line 221
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mChatServiceImpl:Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    return-object v0
.end method

.method public static getContactService()Lcom/sec/internal/tapi/service/api/ContactServiceImpl;
    .locals 1

    .line 245
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContactServiceImpl:Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    return-object v0
.end method

.method public static getFtService()Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;
    .locals 1

    .line 225
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileTransferingServiceImpl:Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    return-object v0
.end method

.method public static getGlsService()Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;
    .locals 1

    .line 241
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mGeolocSharingServiceImpl:Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    return-object v0
.end method

.method public static getHistoryService()Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;
    .locals 1

    .line 253
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mHistoryLogServiceImpl:Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

    return-object v0
.end method

.method public static getIshService()Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;
    .locals 1

    .line 233
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mImageSharingServiceImpl:Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    return-object v0
.end method

.method public static getMulSessionService()Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;
    .locals 1

    .line 257
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mMultimediaSessionServiceImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    return-object v0
.end method

.method public static getVshService()Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;
    .locals 1

    .line 237
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mVideoSharingServiceImpl:Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    return-object v0
.end method

.method public static getfileUpService()Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;
    .locals 1

    .line 229
    sget-object v0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileUploadServiceImpl:Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    return-object v0
.end method

.method public static isSupportTapi()Z
    .locals 5

    .line 84
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    .line 85
    .local v0, "phoneCount":I
    const/4 v1, 0x0

    .line 86
    .local v1, "rcsEnabled":Z
    const/4 v2, 0x0

    .local v2, "phoneId":I
    :goto_0
    if-ge v2, v0, :cond_1

    .line 87
    nop

    .line 88
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 87
    const-string/jumbo v4, "rcs"

    invoke-static {v3, v4, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v1, v4

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 91
    .end local v2    # "phoneId":I
    :cond_1
    return v1
.end method

.method public static setmCapabilityServiceImpl(Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;)V
    .locals 0
    .param p0, "mCapabilityServiceImpl"    # Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    .line 209
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mCapabilityServiceImpl:Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    .line 210
    return-void
.end method

.method public static setmChatServiceImpl(Lcom/sec/internal/tapi/service/api/ChatServiceImpl;)V
    .locals 0
    .param p0, "mChatServiceImpl"    # Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    .line 181
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mChatServiceImpl:Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    .line 182
    return-void
.end method

.method public static setmContactServiceImpl(Lcom/sec/internal/tapi/service/api/ContactServiceImpl;)V
    .locals 0
    .param p0, "mContactServiceImpl"    # Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    .line 205
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContactServiceImpl:Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    .line 206
    return-void
.end method

.method public static setmFileTransferingServiceImpl(Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;)V
    .locals 0
    .param p0, "mFileTransferingServiceImpl"    # Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    .line 185
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileTransferingServiceImpl:Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    .line 186
    return-void
.end method

.method public static setmFileUploadServiceImpl(Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;)V
    .locals 0
    .param p0, "mFileUploadServiceImpl"    # Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    .line 189
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileUploadServiceImpl:Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    .line 190
    return-void
.end method

.method public static setmGeolocSharingServiceImpl(Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;)V
    .locals 0
    .param p0, "mGeolocSharingServiceImpl"    # Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    .line 197
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mGeolocSharingServiceImpl:Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    .line 198
    return-void
.end method

.method public static setmHistoryLogServiceImpl(Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;)V
    .locals 0
    .param p0, "mHistoryLogServiceImpl"    # Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

    .line 217
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mHistoryLogServiceImpl:Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

    .line 218
    return-void
.end method

.method public static setmImageSharingServiceImpl(Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;)V
    .locals 0
    .param p0, "mImageSharingServiceImpl"    # Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    .line 193
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mImageSharingServiceImpl:Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    .line 194
    return-void
.end method

.method public static setmMultimediaSessionServiceImpl(Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;)V
    .locals 0
    .param p0, "mMultimediaSessionServiceImpl"    # Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    .line 213
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mMultimediaSessionServiceImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    .line 214
    return-void
.end method

.method public static setmVideoSharingServiceImpl(Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;)V
    .locals 0
    .param p0, "mVideoSharingServiceImpl"    # Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    .line 201
    sput-object p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mVideoSharingServiceImpl:Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    .line 202
    return-void
.end method


# virtual methods
.method public broadcastServiceUp()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "broadcastServiceUp"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-static {}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->isSupportTapi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.gsma.services.rcs.action.SERVICE_UP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 98
    .local v0, "serviceUp":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 100
    .end local v0    # "serviceUp":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method public createTapiServices()V
    .locals 6

    .line 140
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "createTapiServices"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v1, Lcom/sec/internal/ims/im/ImModule;

    .line 144
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 145
    .local v0, "imModule":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v1, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v1}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmFileTransferingServiceImpl(Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;)V

    .line 147
    new-instance v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v1}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmChatServiceImpl(Lcom/sec/internal/tapi/service/api/ChatServiceImpl;)V

    .line 149
    new-instance v1, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v1}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmFileUploadServiceImpl(Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;)V

    .line 151
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    const-class v2, Lcom/sec/internal/ims/csh/ImageShareModule;

    .line 152
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 153
    .local v1, "imageShareModule":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v2, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    invoke-direct {v2, v1}, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v2}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmImageSharingServiceImpl(Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;)V

    .line 156
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    const-class v3, Lcom/sec/internal/ims/gls/GlsModule;

    .line 157
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 158
    .local v2, "glsModule":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v3, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4, v2}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v3}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmGeolocSharingServiceImpl(Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;)V

    .line 160
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    const-class v4, Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 161
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 162
    .local v3, "videoShareModule":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v4, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    invoke-direct {v4, v3}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v4}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmVideoSharingServiceImpl(Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;)V

    .line 164
    new-instance v4, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;

    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/sec/internal/tapi/service/api/ContactServiceImpl;-><init>(Landroid/content/Context;)V

    invoke-static {v4}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmContactServiceImpl(Lcom/sec/internal/tapi/service/api/ContactServiceImpl;)V

    .line 165
    new-instance v4, Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;-><init>(Landroid/content/Context;)V

    invoke-static {v4}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmCapabilityServiceImpl(Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;)V

    .line 167
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/session/SessionModule;

    .line 168
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 169
    .local v4, "sessionModule":Lcom/sec/internal/ims/ServiceModuleBase;
    new-instance v5, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    invoke-direct {v5, v4}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;-><init>(Lcom/sec/internal/ims/ServiceModuleBase;)V

    invoke-static {v5}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmMultimediaSessionServiceImpl(Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;)V

    .line 171
    new-instance v5, Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;

    invoke-direct {v5}, Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;-><init>()V

    invoke-static {v5}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->setmHistoryLogServiceImpl(Lcom/sec/internal/tapi/service/api/HistoryLogServiceImpl;)V

    .line 173
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance(Landroid/content/Context;)Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 174
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->updateTapiSettings()V

    .line 177
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->broadcastServiceUp()V

    .line 178
    return-void
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 8

    .line 403
    const-string v0, "im"

    const-string/jumbo v1, "slm"

    const-string v2, "ft"

    const-string v3, "ft_http"

    const-string/jumbo v4, "options"

    const-string/jumbo v5, "presence"

    const-string v6, "is"

    const-string/jumbo v7, "vs"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 428
    return-void
.end method

.method public notifyRegistrationStatusToTapiClient(ZI)V
    .locals 3
    .param p1, "status"    # Z
    .param p2, "errorCode"    # I

    .line 103
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyRegistrationStatusToTapiClient : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    sget-object v0, Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 106
    .local v0, "reasonCode":Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;
    const/16 v1, 0xc8

    if-eq p2, v1, :cond_0

    .line 107
    sget-object v0, Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;->CONNECTION_LOST:Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 109
    :cond_0
    invoke-static {}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->isSupportTapi()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 110
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mChatServiceImpl:Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 112
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileTransferingServiceImpl:Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 114
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mFileUploadServiceImpl:Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/FileUploadServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 116
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mImageSharingServiceImpl:Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/ImageSharingServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 121
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mGeolocSharingServiceImpl:Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/GeolocSharingServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 123
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mVideoSharingServiceImpl:Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/VideoSharingServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 127
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mCapabilityServiceImpl:Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/CapabilityServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 129
    sget-object v1, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mMultimediaSessionServiceImpl:Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/tapi/service/api/MultimediaSessionServiceImpl;->notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V

    .line 137
    :cond_1
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 78
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 79
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistered()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->notifyRegistrationStatusToTapiClient(ZI)V

    .line 81
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 65
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 66
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered() services : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance(Landroid/content/Context;)Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 68
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->updateSettings()V

    .line 69
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->updateTapiSettings()V

    .line 70
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->loadCCAndAC()V

    .line 71
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->initialize()V

    .line 73
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->notifyRegistrationStatusToTapiClient(ZI)V

    .line 74
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsServiceSwitch updated."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 385
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ServiceSwitch not updated for defaultphoneId, return."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    return-void

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "rcs"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move v0, v1

    .line 391
    .local v0, "bIsRcsEnable":Z
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ImsServiceSwitch active:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/TapiServiceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 393
    .local v1, "cr":Landroid/content/ContentResolver;
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 394
    .local v2, "values":Landroid/content/ContentValues;
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "value"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    const-string v3, "ServiceActivated"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 396
    .local v3, "whereArgs":[Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "key"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "=?"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 398
    .local v4, "WHERE_CLAUSE":Ljava/lang/String;
    sget-object v5, Lcom/gsma/services/rcs/CommonServiceConfiguration$Settings;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v5, v2, v4, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 399
    return-void
.end method
