.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field private final synthetic f$1:Landroid/telephony/ims/ImsCallProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;->f$1:Landroid/telephony/ims/ImsCallProfile;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;->f$1:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->lambda$createCallSessionInterface$3$SecCompatImsService$SecMmTelFeature(Landroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method
