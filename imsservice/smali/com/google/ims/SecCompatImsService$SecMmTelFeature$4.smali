.class Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;
.super Lcom/google/ims/SecCompatImsService$ConfigListener;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->setSingleCapability(Lcom/android/ims/internal/IImsConfig;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field final synthetic val$c:Landroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;

.field final synthetic val$cap:Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

.field final synthetic val$value:I


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;IILjava/util/concurrent/CountDownLatch;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;)V
    .registers 8

    .line 846
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput p5, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$value:I

    iput-object p6, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$c:Landroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;

    iput-object p7, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$cap:Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    invoke-direct {p0, p2, p3, p4}, Lcom/google/ims/SecCompatImsService$ConfigListener;-><init>(IILjava/util/concurrent/CountDownLatch;)V

    return-void
.end method


# virtual methods
.method public setFeatureValueReceived(I)V
    .registers 5

    .line 849
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$value:I

    if-eq p1, v0, :cond_18

    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$c:Landroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;

    if-eqz p1, :cond_18

    .line 850
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$cap:Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 851
    invoke-virtual {v0}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v0

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;->val$cap:Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    invoke-virtual {v1}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v1

    const/4 v2, -0x1

    .line 850
    invoke-virtual {p1, v0, v1, v2}, Landroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;->onChangeCapabilityConfigurationError(III)V

    .line 854
    :cond_18
    return-void
.end method
