.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$1$bkyqy-YpQ36TOI3O0YOoFZXO8I8;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;->lambda$onReceive$0$SecCompatImsService$SecMmTelFeature$1(Ljava/lang/String;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method
