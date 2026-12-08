.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field private final synthetic f$1:Landroid/app/PendingIntent;

.field private final synthetic f$2:Lcom/android/ims/internal/IImsRegistrationListener;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$1:Landroid/app/PendingIntent;

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$2:Lcom/android/ims/internal/IImsRegistrationListener;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$1:Landroid/app/PendingIntent;

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$6ZyWTbAFfuHEjp8SwnNGoxwDNTg;->f$2:Lcom/android/ims/internal/IImsRegistrationListener;

    invoke-virtual {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$startSession$0$SecCompatImsService$SecMMTelFeature(Landroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;Lcom/android/ims/internal/IImsService;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
