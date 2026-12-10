.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$RemoteCall;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecImsConfig;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;->f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;->f$1:I

    return-void
.end method


# virtual methods
.method public final run(Lcom/android/ims/internal/IImsService;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;->f$0:Lcom/google/ims/SecCompatImsService$SecImsConfig;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecImsConfig$os45WhcetnX9fq1Vilt1EQUVc88;->f$1:I

    invoke-virtual {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecImsConfig;->lambda$getConfigInt$0$SecCompatImsService$SecImsConfig(ILcom/android/ims/internal/IImsService;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
