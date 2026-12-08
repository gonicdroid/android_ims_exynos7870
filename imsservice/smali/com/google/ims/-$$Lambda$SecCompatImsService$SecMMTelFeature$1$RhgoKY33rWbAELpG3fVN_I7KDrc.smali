.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:[I

.field private final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(I[I[I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$0:I

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$1:[I

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$2:[I

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 5

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$0:I

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$1:[I

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;->f$2:[I

    invoke-static {v0, v1, v2, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationFeatureCapabilityChanged$4(I[I[ILcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
