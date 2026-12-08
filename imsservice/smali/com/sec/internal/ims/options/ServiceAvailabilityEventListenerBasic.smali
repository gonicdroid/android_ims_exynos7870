.class public Lcom/sec/internal/ims/options/ServiceAvailabilityEventListenerBasic;
.super Ljava/lang/Object;
.source "ServiceAvailabilityEventListenerBasic.java"

# interfaces
.implements Lcom/sec/internal/ims/options/IServiceAvailabilityEventListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceAvailabilityUpdate(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;)V
    .locals 0
    .param p1, "ownIMSI"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "timestamp"    # Ljava/util/Date;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 30
    return-void
.end method
