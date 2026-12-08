.class public Lcom/google/ims/SecCompatImsService;
.super Landroid/telephony/ims/compat/ImsService;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/SecCompatImsService$SecMMTelFeature;,
        Lcom/google/ims/SecCompatImsService$RemoteAction;,
        Lcom/google/ims/SecCompatImsService$RemoteCall;
    }
.end annotation


# static fields
.field private static final IMS6_SERVICE:Ljava/lang/String; = "ims6"

.field private static final TAG:Ljava/lang/String; = "SecCompatImsService"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Landroid/telephony/ims/compat/ImsService;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateEmergencyMMTelImsFeature(I)Landroid/telephony/ims/compat/feature/MMTelFeature;
    .registers 4

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreateEmergencyMMTelImsFeature slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public onCreateMMTelImsFeature(I)Landroid/telephony/ims/compat/feature/MMTelFeature;
    .registers 4

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreateMMTelImsFeature slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method
