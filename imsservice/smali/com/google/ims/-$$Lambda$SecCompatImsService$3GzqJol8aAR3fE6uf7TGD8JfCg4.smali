.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;->f$0:Landroid/content/Context;

    iput p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;->f$0:Landroid/content/Context;

    iget v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$3GzqJol8aAR3fE6uf7TGD8JfCg4;->f$1:I

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService;->lambda$ensureImsApnAsync$0(Landroid/content/Context;I)V

    return-void
.end method
