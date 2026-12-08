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

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

.field private volatile mLastAssocUris:[Landroid/net/Uri;

.field private volatile mLastDisabledFeatures:[I

.field private volatile mLastEnabledFeatures:[I

.field private volatile mLastRegTech:I

.field private final mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/ims/internal/IImsRegistrationListener;",
            ">;"
        }
    .end annotation
.end field

.field private mSessionId:I

.field private final mSlotId:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 263
    invoke-direct {p0}, Landroid/telephony/ims/compat/feature/MMTelFeature;-><init>()V

    .line 146
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 147
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 149
    const/4 v0, -0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    .line 150
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    .line 151
    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    .line 152
    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    .line 183
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 264
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    .line 265
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    .line 266
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->setFeatureState(I)V

    .line 267
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    iget p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-static {p1, p2}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 268
    return-void
.end method

.method static synthetic access$002(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;I)I
    .registers 2

    .line 143
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    return p1
.end method

.method static synthetic access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    .registers 2

    .line 143
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    return-void
.end method

.method static synthetic access$200(I)I
    .registers 1

    .line 143
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->toRilRadioTech(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$402(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    return-object p1
.end method

.method static synthetic access$502(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    return-object p1
.end method

.method static synthetic access$602(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[Landroid/net/Uri;)[Landroid/net/Uri;
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I
    .registers 1

    .line 143
    iget p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    return p0
.end method

.method static synthetic access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Landroid/content/Context;
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    .line 161
    if-nez p1, :cond_3

    return-void

    .line 162
    :cond_3
    invoke-interface {p1}, Lcom/android/ims/internal/IImsRegistrationListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 163
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/ims/internal/IImsRegistrationListener;

    .line 164
    invoke-interface {v2}, Lcom/android/ims/internal/IImsRegistrationListener;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    if-ne v2, v0, :cond_20

    return-void

    .line 165
    :cond_20
    goto :goto_d

    .line 166
    :cond_21
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    return-void
.end method

.method private callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;",
            "Lcom/google/ims/SecCompatImsService$RemoteCall<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 276
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 277
    if-nez v0, :cond_7

    return-object p2

    .line 278
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 280
    :try_start_b
    invoke-interface {p3, v0}, Lcom/google/ims/SecCompatImsService$RemoteCall;->run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_15
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 285
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 280
    return-object p1

    .line 285
    :catchall_13
    move-exception p1

    goto :goto_31

    .line 281
    :catch_15
    move-exception p3

    .line 282
    :try_start_16
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2c
    .catchall {:try_start_16 .. :try_end_2c} :catchall_13

    .line 283
    nop

    .line 285
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 283
    return-object p2

    .line 285
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method private getIms()Lcom/android/ims/internal/IImsService;
    .registers 2

    .line 271
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 272
    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/android/ims/internal/IImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/ims/internal/IImsService;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return-object v0
.end method

.method static synthetic lambda$createCallProfile$5(IIILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 357
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$createCallSession$6(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 364
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$endSession$1(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 317
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->close(I)V

    return-void
.end method

.method static synthetic lambda$getPendingCallSession$7(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 370
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method private notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    .registers 6

    .line 174
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ims/internal/IImsRegistrationListener;

    .line 176
    :try_start_12
    invoke-interface {p1, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;->call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    .line 179
    goto :goto_1e

    .line 177
    :catch_16
    move-exception v1

    .line 178
    const-string v2, "SecCompatImsService"

    const-string v3, "reg listener callback failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    :goto_1e
    goto :goto_6

    .line 181
    :cond_1f
    return-void
.end method

.method private runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 7

    .line 290
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 291
    if-nez v0, :cond_7

    return-void

    .line 292
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 294
    :try_start_b
    invoke-interface {p2, v0}, Lcom/google/ims/SecCompatImsService$RemoteAction;->run(Lcom/android/ims/internal/IImsService;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_14
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 298
    :goto_e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 299
    goto :goto_2c

    .line 298
    :catchall_12
    move-exception p1

    goto :goto_2d

    .line 295
    :catch_14
    move-exception p2

    .line 296
    :try_start_15
    const-string v0, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_12

    goto :goto_e

    .line 300
    :goto_2c
    return-void

    .line 298
    :goto_2d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method private static toRilRadioTech(I)I
    .registers 2

    .line 155
    if-nez p0, :cond_5

    const/16 p0, 0xe

    return p0

    .line 156
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 p0, 0x12

    return p0

    .line 157
    :cond_b
    return p0
.end method


# virtual methods
.method public addRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    .line 333
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 334
    if-eqz p1, :cond_2c

    .line 336
    :try_start_5
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    if-ltz v0, :cond_e

    .line 337
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationConnectedWithRadioTech(I)V

    .line 339
    :cond_e
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    if-eqz v0, :cond_17

    .line 340
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V

    .line 342
    :cond_17
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    if-eqz v0, :cond_23

    .line 343
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    invoke-interface {p1, v0, v1, v2}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationFeatureCapabilityChanged(I[I[I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_23} :catch_24

    .line 348
    :cond_23
    goto :goto_2c

    .line 346
    :catch_24
    move-exception p1

    .line 347
    const-string v0, "SecCompatImsService"

    const-string v1, "replay reg state failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    :cond_2c
    :goto_2c
    new-instance p1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$Va4jm0nizOeKjOBIeqfA2geT2Ks;

    invoke-direct {p1, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$Va4jm0nizOeKjOBIeqfA2geT2Ks;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v0, "addRegistrationListener"

    invoke-direct {p0, v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 352
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .registers 5

    .line 356
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2SLhCQZUUb11uRp0JpTyYD_MPw4;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2SLhCQZUUb11uRp0JpTyYD_MPw4;-><init>(III)V

    const-string p1, "createCallProfile"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/ims/ImsCallProfile;

    return-object p1
.end method

.method public createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;
    .registers 5

    .line 363
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;-><init>(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)V

    const-string p1, "createCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public endSession(I)V
    .registers 3

    .line 317
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;-><init>(I)V

    const-string p1, "endSession"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 318
    return-void
.end method

.method public getConfigInterface()Lcom/android/ims/internal/IImsConfig;
    .registers 4

    .line 387
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const/4 v1, 0x0

    const-string v2, "getConfigInterface"

    invoke-direct {p0, v2, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsConfig;

    .line 389
    if-nez v0, :cond_11

    .line 390
    return-object v1

    .line 392
    :cond_11
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsConfig;)V

    return-object v1
.end method

.method public getEcbmInterface()Landroid/telephony/ims/stub/ImsEcbmImplBase;
    .registers 4

    .line 511
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getEcbmInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsEcbm;

    .line 513
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsEcbm;)V

    return-object v1
.end method

.method public getMultiEndpointInterface()Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
    .registers 4

    .line 528
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getMultiEndpointInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsMultiEndpoint;

    .line 530
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsMultiEndpoint;)V

    return-object v1
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4

    .line 369
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;

    invoke-direct {v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;-><init>(ILjava/lang/String;)V

    const-string p1, "getPendingCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    return-object p1
.end method

.method public getUtInterface()Landroid/telephony/ims/stub/ImsUtImplBase;
    .registers 4

    .line 375
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getUtInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsUt;

    .line 377
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsUt;)V

    return-object v1
.end method

.method public isConnected(II)Z
    .registers 5

    .line 322
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;II)V

    const-string p1, "isConnected"

    invoke-direct {p0, p1, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public isOpened()Z
    .registers 4

    .line 328
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0MdAhRjaTZC9LTmrJO-9mjNwMYc;

    invoke-direct {v1, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0MdAhRjaTZC9LTmrJO-9mjNwMYc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v2, "isOpened"

    invoke-direct {p0, v2, v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public synthetic lambda$addRegistrationListener$4$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 351
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2, v1}, Lcom/android/ims/internal/IImsService;->addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method

.method public synthetic lambda$getConfigInterface$9$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsConfig;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 388
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getEcbmInterface$12$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsEcbm;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 512
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getEcbmInterface(I)Lcom/android/ims/internal/IImsEcbm;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getMultiEndpointInterface$14$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsMultiEndpoint;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 529
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getMultiEndpointInterface(I)Lcom/android/ims/internal/IImsMultiEndpoint;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getUtInterface$8$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsUt;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 376
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getUtInterface(I)Lcom/android/ims/internal/IImsUt;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isConnected$2$SecCompatImsService$SecMMTelFeature(IILcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 323
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->isConnected(III)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$isOpened$3$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 328
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->isOpened(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$setUiTTYMode$13$SecCompatImsService$SecMMTelFeature(ILandroid/os/Message;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 523
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->setUiTTYMode(IILandroid/os/Message;)V

    return-void
.end method

.method public synthetic lambda$startSession$0$SecCompatImsService$SecMMTelFeature(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsService;)Ljava/lang/Integer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 307
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    const/4 v2, 0x1

    invoke-interface {p2, v0, v2, p1, v1}, Lcom/android/ims/internal/IImsService;->open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$turnOffIms$11$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 506
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOffIms(I)V

    return-void
.end method

.method public synthetic lambda$turnOnIms$10$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsService;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 501
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V

    return-void
.end method

.method public setUiTTYMode(ILandroid/os/Message;)V
    .registers 4

    .line 523
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;ILandroid/os/Message;)V

    const-string p1, "setUiTTYMode"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 524
    return-void
.end method

.method public startSession(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .registers 5

    .line 304
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 305
    invoke-direct {p0, p2}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 306
    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$d2GIT2u9-utib_9bCms3NUCWLsc;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$d2GIT2u9-utib_9bCms3NUCWLsc;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Landroid/app/PendingIntent;)V

    const-string p1, "startSession"

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 309
    if-lez p1, :cond_24

    .line 310
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 312
    :cond_24
    return p1
.end method

.method public turnOffIms()V
    .registers 3

    .line 506
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOffIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 507
    return-void
.end method

.method public turnOnIms()V
    .registers 3

    .line 501
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOnIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 502
    return-void
.end method
