.class public final synthetic Lcom/google/ims/-$$Lambda$WGHEUZVLHIza6D6tWScIVk2v2Zs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionCall;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$WGHEUZVLHIza6D6tWScIVk2v2Zs;->f$0:Lcom/android/ims/internal/IImsCallSession;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$WGHEUZVLHIza6D6tWScIVk2v2Zs;->f$0:Lcom/android/ims/internal/IImsCallSession;

    invoke-interface {v0}, Lcom/android/ims/internal/IImsCallSession;->isMultiparty()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
