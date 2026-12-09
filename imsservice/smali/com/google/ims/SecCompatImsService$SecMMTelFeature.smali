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
        Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;,
        Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;,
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

    .line 265
    invoke-direct {p0}, Landroid/telephony/ims/compat/feature/MMTelFeature;-><init>()V

    .line 148
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 149
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 151
    const/4 v0, -0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    .line 152
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    .line 153
    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    .line 154
    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    .line 185
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 266
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    .line 267
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    .line 268
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->setFeatureState(I)V

    .line 269
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    iget p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-static {p1, p2}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 270
    return-void
.end method

.method static synthetic access$002(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;I)I
    .registers 2

    .line 145
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    return p1
.end method

.method static synthetic access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    .registers 2

    .line 145
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Landroid/content/Context;
    .registers 1

    .line 145
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(I)I
    .registers 1

    .line 145
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->toRilRadioTech(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 145
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic access$402(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I
    .registers 2

    .line 145
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    return-object p1
.end method

.method static synthetic access$502(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I
    .registers 2

    .line 145
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    return-object p1
.end method

.method static synthetic access$602(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[Landroid/net/Uri;)[Landroid/net/Uri;
    .registers 2

    .line 145
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic access$700(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 145
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V

    return-void
.end method

.method static synthetic access$800(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 145
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)I
    .registers 1

    .line 145
    iget p0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    return p0
.end method

.method private addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    .line 163
    if-nez p1, :cond_3

    return-void

    .line 164
    :cond_3
    invoke-interface {p1}, Lcom/android/ims/internal/IImsRegistrationListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 165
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

    .line 166
    invoke-interface {v2}, Lcom/android/ims/internal/IImsRegistrationListener;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    if-ne v2, v0, :cond_20

    return-void

    .line 167
    :cond_20
    goto :goto_d

    .line 168
    :cond_21
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 169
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

    .line 278
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 279
    if-nez v0, :cond_7

    return-object p2

    .line 280
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 282
    :try_start_b
    invoke-interface {p3, v0}, Lcom/google/ims/SecCompatImsService$RemoteCall;->run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_f} :catch_15
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 287
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 282
    return-object p1

    .line 287
    :catchall_13
    move-exception p1

    goto :goto_31

    .line 283
    :catch_15
    move-exception p3

    .line 284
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

    .line 285
    nop

    .line 287
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 285
    return-object p2

    .line 287
    :goto_31
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method private getIms()Lcom/android/ims/internal/IImsService;
    .registers 2

    .line 273
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 274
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

    .line 359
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

    .line 565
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

    .line 319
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

    .line 571
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsService;->getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method private notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    .registers 6

    .line 176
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

    .line 178
    :try_start_12
    invoke-interface {p1, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;->call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    .line 181
    goto :goto_1e

    .line 179
    :catch_16
    move-exception v1

    .line 180
    const-string v2, "SecCompatImsService"

    const-string v3, "reg listener callback failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    :goto_1e
    goto :goto_6

    .line 183
    :cond_1f
    return-void
.end method

.method private runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    .registers 7

    .line 292
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getIms()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 293
    if-nez v0, :cond_7

    return-void

    .line 294
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 296
    :try_start_b
    invoke-interface {p2, v0}, Lcom/google/ims/SecCompatImsService$RemoteAction;->run(Lcom/android/ims/internal/IImsService;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_14
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 300
    :goto_e
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 301
    goto :goto_2c

    .line 300
    :catchall_12
    move-exception p1

    goto :goto_2d

    .line 297
    :catch_14
    move-exception p2

    .line 298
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

    .line 302
    :goto_2c
    return-void

    .line 300
    :goto_2d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method private static runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 380
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 382
    :try_start_4
    invoke-interface {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;->run()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_c

    .line 384
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 385
    nop

    .line 386
    return-void

    .line 384
    :catchall_c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method private static toRilRadioTech(I)I
    .registers 2

    .line 157
    if-nez p0, :cond_5

    const/16 p0, 0xe

    return p0

    .line 158
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    const/16 p0, 0x12

    return p0

    .line 159
    :cond_b
    return p0
.end method

.method private static withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 371
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 373
    :try_start_4
    invoke-interface {p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;->run()Ljava/lang/Object;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 375
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 373
    return-object p0

    .line 375
    :catchall_c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method private static wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
    .registers 2

    .line 389
    if-nez p0, :cond_4

    .line 390
    const/4 p0, 0x0

    return-object p0

    .line 392
    :cond_4
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    return-object v0
.end method


# virtual methods
.method public addRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    .line 335
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 336
    if-eqz p1, :cond_2c

    .line 338
    :try_start_5
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    if-ltz v0, :cond_e

    .line 339
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationConnectedWithRadioTech(I)V

    .line 341
    :cond_e
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    if-eqz v0, :cond_17

    .line 342
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V

    .line 344
    :cond_17
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    if-eqz v0, :cond_23

    .line 345
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I

    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I

    invoke-interface {p1, v0, v1, v2}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationFeatureCapabilityChanged(I[I[I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_23} :catch_24

    .line 350
    :cond_23
    goto :goto_2c

    .line 348
    :catch_24
    move-exception p1

    .line 349
    const-string v0, "SecCompatImsService"

    const-string v1, "replay reg state failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 352
    :cond_2c
    :goto_2c
    new-instance p1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$Va4jm0nizOeKjOBIeqfA2geT2Ks;

    invoke-direct {p1, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$Va4jm0nizOeKjOBIeqfA2geT2Ks;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v0, "addRegistrationListener"

    invoke-direct {p0, v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 354
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .registers 5

    .line 358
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

    .line 564
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;

    invoke-direct {v0, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$9_7P1YzP44g25HvNZ8WEa9Crbmc;-><init>(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)V

    const-string p1, "createCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public endSession(I)V
    .registers 3

    .line 319
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;

    invoke-direct {v0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iB-gYGLgKEtmSKKPm5rLd6ZFVx0;-><init>(I)V

    const-string p1, "endSession"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 320
    return-void
.end method

.method public getConfigInterface()Lcom/android/ims/internal/IImsConfig;
    .registers 4

    .line 588
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2htX_Nshi-5pyHQrj94s2nmqblw;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const/4 v1, 0x0

    const-string v2, "getConfigInterface"

    invoke-direct {p0, v2, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsConfig;

    .line 590
    if-nez v0, :cond_11

    .line 591
    return-object v1

    .line 593
    :cond_11
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$4;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsConfig;)V

    return-object v1
.end method

.method public getEcbmInterface()Landroid/telephony/ims/stub/ImsEcbmImplBase;
    .registers 4

    .line 712
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$8IiAogePd1_C_Iu7hiNTTXuJy4w;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getEcbmInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsEcbm;

    .line 714
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsEcbm;)V

    return-object v1
.end method

.method public getMultiEndpointInterface()Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
    .registers 4

    .line 729
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$BfkiXLhvmCKkePshtdBGIXzikUk;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getMultiEndpointInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsMultiEndpoint;

    .line 731
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$6;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$6;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsMultiEndpoint;)V

    return-object v1
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4

    .line 570
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;

    invoke-direct {v0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$0A7EzbE2FlMkA-nvCRSg2JWGYa4;-><init>(ILjava/lang/String;)V

    const-string p1, "getPendingCallSession"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public getUtInterface()Landroid/telephony/ims/stub/ImsUtImplBase;
    .registers 4

    .line 576
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$UAZKBPUBBqeCdgnzgq_c6Q4MoNE;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "getUtInterface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsUt;

    .line 578
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$3;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsUt;)V

    return-object v1
.end method

.method public isConnected(II)Z
    .registers 5

    .line 324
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

    .line 330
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

    .line 353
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

    .line 589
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

    .line 713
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

    .line 730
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

    .line 577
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

    .line 325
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

    .line 330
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

    .line 724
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

    .line 309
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

    .line 707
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

    .line 702
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->turnOnIms(I)V

    return-void
.end method

.method public setUiTTYMode(ILandroid/os/Message;)V
    .registers 4

    .line 724
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;ILandroid/os/Message;)V

    const-string p1, "setUiTTYMode"

    invoke-direct {p0, p1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 725
    return-void
.end method

.method public startSession(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .registers 5

    .line 306
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSlotId:I

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 307
    invoke-direct {p0, p2}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->addRegListenerIfAbsent(Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 308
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

    .line 311
    if-lez p1, :cond_24

    .line 312
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mSessionId:I

    .line 314
    :cond_24
    return p1
.end method

.method public turnOffIms()V
    .registers 3

    .line 707
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$b2hElS-JV1OACv3n0wALYfIogXg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOffIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 708
    return-void
.end method

.method public turnOnIms()V
    .registers 3

    .line 702
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$L3y_BcXeHKgP0fYOP9ICaBfFXZg;-><init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V

    const-string v1, "turnOnIms"

    invoke-direct {p0, v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 703
    return-void
.end method
