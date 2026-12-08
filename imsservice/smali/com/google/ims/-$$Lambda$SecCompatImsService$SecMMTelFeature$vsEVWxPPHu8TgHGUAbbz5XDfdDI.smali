.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:Landroid/telephony/ims/ImsCallProfile;

.field private final synthetic f$2:Lcom/android/ims/internal/IImsCallSessionListener;


# direct methods
.method public synthetic constructor <init>(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$0:I

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$1:Landroid/telephony/ims/ImsCallProfile;

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$2:Lcom/android/ims/internal/IImsCallSessionListener;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$0:I

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$1:Landroid/telephony/ims/ImsCallProfile;

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$vsEVWxPPHu8TgHGUAbbz5XDfdDI;->f$2:Lcom/android/ims/internal/IImsCallSessionListener;

    invoke-static {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$createCallSession$0(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method
