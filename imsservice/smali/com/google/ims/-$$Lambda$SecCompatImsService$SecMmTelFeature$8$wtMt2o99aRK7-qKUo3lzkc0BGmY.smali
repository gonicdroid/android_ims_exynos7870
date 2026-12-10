.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:C


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;C)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-char p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;->f$1:C

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-char v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$wtMt2o99aRK7-qKUo3lzkc0BGmY;->f$1:C

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->lambda$startDtmf$16(Lcom/android/ims/internal/IImsCallSession;C)V

    return-void
.end method
