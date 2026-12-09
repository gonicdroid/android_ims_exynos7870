.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:I

.field private final synthetic f$2:Landroid/telephony/ims/ImsStreamMediaProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$1:I

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$2:Landroid/telephony/ims/ImsStreamMediaProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$1:I

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$64nPU3m2vtuK0B2v9ugbNBNfGlE;->f$2:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-static {v0, v1, v2}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->lambda$accept$5(Lcom/android/ims/internal/IImsCallSession;ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    return-void
.end method
