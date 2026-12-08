.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$u9Q9-gYRYcYVkXx_D722LAbGty8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$u9Q9-gYRYcYVkXx_D722LAbGty8;->f$0:I

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$u9Q9-gYRYcYVkXx_D722LAbGty8;->f$0:I

    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationProgressingWithRadioTech$1(ILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
