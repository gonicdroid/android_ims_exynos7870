.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;->f$0:I

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;->f$0:I

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$mbfDsvbTM0m6zJebSVNuGMOQWho;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$getPendingCallSession$0(ILjava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method
