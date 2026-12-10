.class final Lcom/google/ims/SecCompatImsService$SecImsRegistration;
.super Landroid/telephony/ims/stub/ImsRegistrationImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecImsRegistration"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 274
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsRegistrationImplBase;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$1;)V
    .registers 2

    .line 274
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsRegistration;-><init>()V

    return-void
.end method
