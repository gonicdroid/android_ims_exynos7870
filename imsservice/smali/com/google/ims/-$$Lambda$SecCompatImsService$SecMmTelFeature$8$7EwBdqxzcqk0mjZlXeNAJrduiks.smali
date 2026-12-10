.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-boolean p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-boolean v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$7EwBdqxzcqk0mjZlXeNAJrduiks;->f$1:Z

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->lambda$sendRttModifyResponse$19(Lcom/android/ims/internal/IImsCallSession;Z)V

    return-void
.end method
