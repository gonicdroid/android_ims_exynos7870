.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$0:I

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$1:I

    iput p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$2:I

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$0:I

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$1:I

    iget v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$gWBtcwbnxYZiyfB6G8ELmnNYeDo;->f$2:I

    invoke-static {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$createCallProfile$0(IIILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p1

    return-object p1
.end method
