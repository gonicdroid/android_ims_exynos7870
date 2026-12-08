.class final Lcom/google/ims/SecCompatImsService$SecMMTelFeature;
.super Landroid/telephony/ims/compat/feature/MMTelFeature;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecMMTelFeature"
.end annotation


# instance fields
.field private final mSlotId:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 43
    invoke-direct {p0}, Landroid/telephony/ims/compat/feature/MMTelFeature;-><init>()V

    .line 44
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    .line 45
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->setFeatureState(I)V

    .line 46
    return-void
.end method

.method private getIms()Lcom/android/ims/internal/IImsService;
    .registers 2

    .line 49
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 50
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/ims/internal/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/ims/internal/IImsService;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method


# virtual methods
.method public addRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    .line 102
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 103
    if-nez v0, :cond_7

    return-void

    .line 105
    :cond_7
    :try_start_7
    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2, p1}, Lcom/android/ims/internal/IImsService;->addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_d} :catch_e

    .line 108
    goto :goto_16

    .line 106
    :catch_e
    move-exception p1

    .line 107
    const-string v0, "SecCompatImsService"

    const-string v1, "addRegistrationListener failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    :goto_16
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .registers 6

    .line 113
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 114
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 116
    :cond_8
    :try_start_8
    invoke-interface {v0, p1, p2, p3}, Lcom/android/ims/internal/IImsService;->createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p1
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_c} :catch_d

    return-object p1

    .line 117
    :catch_d
    move-exception p1

    .line 118
    const-string p2, "SecCompatImsService"

    const-string p3, "createCallProfile failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    return-object v1
.end method

.method public createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;
    .registers 6

    .line 126
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 127
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 129
    :cond_8
    :try_start_8
    invoke-interface {v0, p1, p2, p3}, Lcom/android/ims/internal/IImsService;->createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_c} :catch_d

    return-object p1

    .line 130
    :catch_d
    move-exception p1

    .line 131
    const-string p2, "SecCompatImsService"

    const-string p3, "createCallSession failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    return-object v1
.end method

.method public endSession(I)V
    .registers 4

    .line 67
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 68
    if-nez v0, :cond_7

    return-void

    .line 70
    :cond_7
    :try_start_7
    invoke-interface {v0, p1}, Lcom/android/ims/internal/IImsService;->close(I)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_a} :catch_b

    .line 73
    goto :goto_13

    .line 71
    :catch_b
    move-exception p1

    .line 72
    const-string v0, "SecCompatImsService"

    const-string v1, "endSession failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    :goto_13
    return-void
.end method

.method public getConfigInterface()Lcom/android/ims/internal/IImsConfig;
    .registers 5

    .line 150
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 151
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 153
    :cond_8
    :try_start_8
    iget v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {v0, v2}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object v0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_e} :catch_f

    return-object v0

    .line 154
    :catch_f
    move-exception v0

    .line 155
    const-string v2, "SecCompatImsService"

    const-string v3, "getConfigInterface failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    return-object v1
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .registers 5

    .line 138
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 139
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 141
    :cond_8
    :try_start_8
    invoke-interface {v0, p1, p2}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_c} :catch_d

    return-object p1

    .line 142
    :catch_d
    move-exception p1

    .line 143
    const-string p2, "SecCompatImsService"

    const-string v0, "getPendingCallSession failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    return-object v1
.end method

.method public isConnected(II)Z
    .registers 6

    .line 78
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 79
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 81
    :cond_8
    const/4 v2, 0x1

    :try_start_9
    invoke-interface {v0, v2, p1, p2}, Lcom/android/ims/internal/IImsService;->isConnected(III)Z

    move-result p1
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_d} :catch_e

    return p1

    .line 82
    :catch_e
    move-exception p1

    .line 83
    const-string p2, "SecCompatImsService"

    const-string v0, "isConnected failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    return v1
.end method

.method public isOpened()Z
    .registers 5

    .line 90
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 91
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 93
    :cond_8
    const/4 v2, 0x1

    :try_start_9
    invoke-interface {v0, v2}, Lcom/android/ims/internal/IImsService;->isOpened(I)Z

    move-result v0
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_d} :catch_e

    return v0

    .line 94
    :catch_e
    move-exception v0

    .line 95
    const-string v2, "SecCompatImsService"

    const-string v3, "isOpened failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    return v1
.end method

.method public setUiTTYMode(ILandroid/os/Message;)V
    .registers 5

    .line 184
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 185
    if-nez v0, :cond_7

    return-void

    .line 187
    :cond_7
    const/4 v1, 0x1

    :try_start_8
    invoke-interface {v0, v1, p1, p2}, Lcom/android/ims/internal/IImsService;->setUiTTYMode(IILandroid/os/Message;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_b} :catch_c

    .line 190
    goto :goto_14

    .line 188
    :catch_c
    move-exception p1

    .line 189
    const-string p2, "SecCompatImsService"

    const-string v0, "setUiTTYMode failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 191
    :goto_14
    return-void
.end method

.method public startSession(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .registers 7

    .line 55
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 56
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 58
    :cond_8
    :try_start_8
    iget v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3, p1, p2}, Lcom/android/ims/internal/IImsService;->open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I

    move-result p1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_f} :catch_10

    return p1

    .line 59
    :catch_10
    move-exception p1

    .line 60
    const-string p2, "SecCompatImsService"

    const-string v0, "startSession failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    return v1
.end method

.method public turnOffIms()V
    .registers 4

    .line 173
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 174
    if-nez v0, :cond_7

    return-void

    .line 176
    :cond_7
    :try_start_7
    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsService;->turnOffIms(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    .line 179
    goto :goto_15

    .line 177
    :catch_d
    move-exception v0

    .line 178
    const-string v1, "SecCompatImsService"

    const-string v2, "turnOffIms failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    :goto_15
    return-void
.end method

.method public turnOnIms()V
    .registers 4

    .line 162
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 163
    if-nez v0, :cond_7

    return-void

    .line 165
    :cond_7
    :try_start_7
    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {v0, v1}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    .line 168
    goto :goto_15

    .line 166
    :catch_d
    move-exception v0

    .line 167
    const-string v1, "SecCompatImsService"

    const-string v2, "turnOnIms failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    :goto_15
    return-void
.end method
