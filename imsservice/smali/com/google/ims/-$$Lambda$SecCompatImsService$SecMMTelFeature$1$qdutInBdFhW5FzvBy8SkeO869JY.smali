.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$qdutInBdFhW5FzvBy8SkeO869JY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:Landroid/telephony/ims/ImsReasonInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$qdutInBdFhW5FzvBy8SkeO869JY;->f$0:Landroid/telephony/ims/ImsReasonInfo;

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$qdutInBdFhW5FzvBy8SkeO869JY;->f$0:Landroid/telephony/ims/ImsReasonInfo;

    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationDisconnected$2(Landroid/telephony/ims/ImsReasonInfo;Lcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
