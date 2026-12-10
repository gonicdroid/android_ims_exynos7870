.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

.field private final synthetic f$1:I

.field private final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$1:I

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$1:I

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$ZZrG2TQTzwmfHcPPIhnDRK4v3TE;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecImsConfig;->lambda$setConfig$3$SecCompatImsService$SecImsConfig(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
