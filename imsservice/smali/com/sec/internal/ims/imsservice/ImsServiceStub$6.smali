.class Lcom/sec/internal/ims/imsservice/ImsServiceStub$6;
.super Lcom/sec/internal/ims/imsservice/CallStateTracker$Listener;
.source "ImsServiceStub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ImsServiceStub;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 530
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$6;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Listener;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCallStateChanged(Ljava/util/List;I)V
    .locals 1
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;I)V"
        }
    .end annotation

    .line 533
    .local p1, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$6;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$900(Lcom/sec/internal/ims/imsservice/ImsServiceStub;)Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyCallStateChanged(Ljava/util/List;I)V

    .line 534
    return-void
.end method
