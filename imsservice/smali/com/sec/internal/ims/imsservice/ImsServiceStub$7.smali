.class Lcom/sec/internal/ims/imsservice/ImsServiceStub$7;
.super Ljava/lang/Object;
.source "ImsServiceStub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ImsServiceStub;->registerCallback(Lcom/sec/ims/ImsEventListener;Ljava/lang/String;)V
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

    .line 646
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$7;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 649
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsServiceStub$7;->this$0:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    const-string/jumbo v1, "rcsfw"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->access$1000(Lcom/sec/internal/ims/imsservice/ImsServiceStub;Ljava/lang/String;)V

    .line 650
    return-void
.end method
