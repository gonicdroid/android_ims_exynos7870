.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field private final synthetic f$1:I

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$1:I

    iput p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$2:I

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$1:I

    iget v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$iRCYot3oLCoaSpJB4vovkBiNAC8;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$isConnected$2$SecCompatImsService$SecMMTelFeature(IILcom/android/ims/internal/IImsService;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
