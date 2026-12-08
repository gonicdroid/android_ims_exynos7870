.class Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;
.super Ljava/lang/Object;
.source "CapabilitiesCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilitiesCache$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilitiesCache$3;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    .line 112
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;->this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;->this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilitiesCache$3;->this$0:Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->access$200(Lcom/sec/internal/ims/options/CapabilitiesCache;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tryPersist: try remainder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;->this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    iget-object v1, v1, Lcom/sec/internal/ims/options/CapabilitiesCache$3;->this$0:Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 117
    invoke-static {v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->access$200(Lcom/sec/internal/ims/options/CapabilitiesCache;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    const-string v1, "CapabilitiesCache"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;->this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilitiesCache$3;->this$0:Lcom/sec/internal/ims/options/CapabilitiesCache;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->access$102(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)Z

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilitiesCache$3$1;->this$1:Lcom/sec/internal/ims/options/CapabilitiesCache$3;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilitiesCache$3;->this$0:Lcom/sec/internal/ims/options/CapabilitiesCache;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->access$400(Lcom/sec/internal/ims/options/CapabilitiesCache;Z)V

    .line 121
    :cond_0
    return-void
.end method
