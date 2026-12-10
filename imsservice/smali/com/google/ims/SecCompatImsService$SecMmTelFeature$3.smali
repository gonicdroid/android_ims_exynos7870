.class Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;
.super Lcom/google/ims/SecCompatImsService$ConfigListener;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->queryCapabilityConfiguration(II)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field final synthetic val$result:[I


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;IILjava/util/concurrent/CountDownLatch;[I)V
    .registers 6

    .line 791
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;->this$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput-object p5, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;->val$result:[I

    invoke-direct {p0, p2, p3, p4}, Lcom/google/ims/SecCompatImsService$ConfigListener;-><init>(IILjava/util/concurrent/CountDownLatch;)V

    return-void
.end method


# virtual methods
.method public getFeatureValueReceived(I)V
    .registers 4

    .line 794
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;->val$result:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 795
    return-void
.end method
