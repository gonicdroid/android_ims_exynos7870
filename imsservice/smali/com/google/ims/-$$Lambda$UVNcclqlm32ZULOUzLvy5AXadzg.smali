.class public final synthetic Lcom/google/ims/-$$Lambda$UVNcclqlm32ZULOUzLvy5AXadzg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$UVNcclqlm32ZULOUzLvy5AXadzg;->f$0:Lcom/android/ims/internal/IImsCallSession;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$UVNcclqlm32ZULOUzLvy5AXadzg;->f$0:Lcom/android/ims/internal/IImsCallSession;

    invoke-interface {v0}, Lcom/android/ims/internal/IImsCallSession;->stopDtmf()V

    return-void
.end method
