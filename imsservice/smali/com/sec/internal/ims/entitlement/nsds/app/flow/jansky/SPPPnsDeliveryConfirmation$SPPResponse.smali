.class public Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;
.super Ljava/lang/Object;
.source "SPPPnsDeliveryConfirmation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SPPResponse"
.end annotation


# instance fields
.field public errorCode:I

.field public responseCode:I

.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;)V
    .locals 1
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;

    .line 122
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->responseCode:I

    .line 124
    iput v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/jansky/SPPPnsDeliveryConfirmation$SPPResponse;->errorCode:I

    return-void
.end method
