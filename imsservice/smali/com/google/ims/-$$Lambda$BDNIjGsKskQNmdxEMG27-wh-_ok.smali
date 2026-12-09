.class public final synthetic Lcom/google/ims/-$$Lambda$BDNIjGsKskQNmdxEMG27-wh-_ok;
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

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$BDNIjGsKskQNmdxEMG27-wh-_ok;->f$0:Lcom/android/ims/internal/IImsCallSession;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$BDNIjGsKskQNmdxEMG27-wh-_ok;->f$0:Lcom/android/ims/internal/IImsCallSession;

    invoke-interface {v0}, Lcom/android/ims/internal/IImsCallSession;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v0

    return-object v0
.end method
