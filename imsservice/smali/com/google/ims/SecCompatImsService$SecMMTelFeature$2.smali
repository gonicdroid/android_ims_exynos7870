.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;
.super Landroid/telephony/ims/stub/ImsEcbmImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->getEcbmInterface()Landroid/telephony/ims/stub/ImsEcbmImplBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field final synthetic val$ecbm:Lcom/android/ims/internal/IImsEcbm;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/android/ims/internal/IImsEcbm;)V
    .registers 3

    .line 178
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput-object p2, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$ecbm:Lcom/android/ims/internal/IImsEcbm;

    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsEcbmImplBase;-><init>()V

    return-void
.end method


# virtual methods
.method public getImsEcbm()Lcom/android/ims/internal/IImsEcbm;
    .registers 2

    .line 181
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->val$ecbm:Lcom/android/ims/internal/IImsEcbm;

    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsEcbmImplBase;->getImsEcbm()Lcom/android/ims/internal/IImsEcbm;

    move-result-object v0

    :goto_9
    return-object v0
.end method
