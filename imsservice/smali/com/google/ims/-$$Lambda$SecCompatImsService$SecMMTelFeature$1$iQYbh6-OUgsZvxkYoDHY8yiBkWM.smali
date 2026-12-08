.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$iQYbh6-OUgsZvxkYoDHY8yiBkWM;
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

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$iQYbh6-OUgsZvxkYoDHY8yiBkWM;->f$0:I

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$iQYbh6-OUgsZvxkYoDHY8yiBkWM;->f$0:I

    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationConnectedWithRadioTech$0(ILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
