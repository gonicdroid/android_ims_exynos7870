.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteAction;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

.field private final synthetic f$1:I

.field private final synthetic f$2:Landroid/os/Message;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;ILandroid/os/Message;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$1:I

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$2:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)V
    .registers 5

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$1:I

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$WYqHd5pvI0d8cdDF88t4NShp0J8;->f$2:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->lambda$setUiTTYMode$13$SecCompatImsService$SecMMTelFeature(ILandroid/os/Message;Lcom/android/ims/internal/IImsService;)V

    return-void
.end method
