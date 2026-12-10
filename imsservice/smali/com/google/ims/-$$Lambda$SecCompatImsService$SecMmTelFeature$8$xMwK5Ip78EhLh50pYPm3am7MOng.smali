.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$xMwK5Ip78EhLh50pYPm3am7MOng;->f$1:I

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->lambda$terminate$8(Lcom/android/ims/internal/IImsCallSession;I)V

    return-void
.end method
