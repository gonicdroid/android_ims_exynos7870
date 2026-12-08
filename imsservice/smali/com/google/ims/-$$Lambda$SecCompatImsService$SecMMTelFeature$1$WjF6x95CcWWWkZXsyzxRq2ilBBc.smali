.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;->f$0:I

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;->f$1:I

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 4

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;->f$0:I

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationServiceCapabilityChanged$3(IILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
