.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:C

.field private final synthetic f$2:Landroid/os/Message;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;CLandroid/os/Message;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-char p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$1:C

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$2:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-char v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$1:C

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$6edQqgfyvPWprQFbUPnmCoE9JZM;->f$2:Landroid/os/Message;

    invoke-static {v0, v1, v2}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->lambda$sendDtmf$15(Lcom/android/ims/internal/IImsCallSession;CLandroid/os/Message;)V

    return-void
.end method
