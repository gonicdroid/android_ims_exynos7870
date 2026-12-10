.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$1:I

    iput p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$2:I

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$1:I

    iget v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->lambda$createCallProfile$2$SecCompatImsService$SecMmTelFeature(IILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p1

    return-object p1
.end method
