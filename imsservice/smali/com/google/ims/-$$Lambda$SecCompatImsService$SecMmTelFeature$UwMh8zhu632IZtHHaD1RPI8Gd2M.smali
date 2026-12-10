.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$UwMh8zhu632IZtHHaD1RPI8Gd2M;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$UwMh8zhu632IZtHHaD1RPI8Gd2M;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$UwMh8zhu632IZtHHaD1RPI8Gd2M;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    invoke-virtual {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->lambda$getMultiEndpoint$6$SecCompatImsService$SecMmTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsMultiEndpoint;

    move-result-object p1

    return-object p1
.end method
