.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$KHE5q3khQbAJRfqsTy74PFv33Aw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteAction;


# instance fields
.field private final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$KHE5q3khQbAJRfqsTy74PFv33Aw;->f$0:I

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)V
    .registers 3

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$KHE5q3khQbAJRfqsTy74PFv33Aw;->f$0:I

    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->lambda$onFeatureRemoved$1(ILcom/android/ims/internal/IImsService;)V

    return-void
.end method
