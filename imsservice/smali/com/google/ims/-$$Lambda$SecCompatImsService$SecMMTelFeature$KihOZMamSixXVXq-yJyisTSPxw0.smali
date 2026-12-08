.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteAction;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field private final synthetic f$1:Lcom/android/ims/internal/IImsRegistrationListener;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;->f$1:Lcom/android/ims/internal/IImsRegistrationListener;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)V
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$KihOZMamSixXVXq-yJyisTSPxw0;->f$1:Lcom/android/ims/internal/IImsRegistrationListener;

    invoke-virtual {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$addRegistrationListener$4$SecCompatImsService$SecMMTelFeature(Lcom/android/ims/internal/IImsRegistrationListener;Lcom/android/ims/internal/IImsService;)V

    return-void
.end method
