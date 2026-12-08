.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;
.super Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getMultiEndpointInterface()Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field final synthetic val$mep:Lcom/android/ims/internal/IImsMultiEndpoint;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsMultiEndpoint;)V
    .registers 3

    .line 530
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;->val$mep:Lcom/android/ims/internal/IImsMultiEndpoint;

    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;-><init>()V

    return-void
.end method


# virtual methods
.method public getIImsMultiEndpoint()Lcom/android/ims/internal/IImsMultiEndpoint;
    .registers 2

    .line 533
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$5;->val$mep:Lcom/android/ims/internal/IImsMultiEndpoint;

    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;->getIImsMultiEndpoint()Lcom/android/ims/internal/IImsMultiEndpoint;

    move-result-object v0

    :goto_9
    return-object v0
.end method
