.class Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;
.super Ljava/lang/Object;
.source "CapabilityStorage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->tryApplybatch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    .line 1168
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;->this$1:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1171
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;->this$1:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tryApplybatch: timeout, try remainder "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;->this$1:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    iget-object v1, v1, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    .line 1173
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1172
    const-string v1, "CapabilityStorage"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1174
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;->this$1:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->timeout:Z

    .line 1175
    invoke-static {}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$400()Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->tryApplybatch()V

    .line 1177
    :cond_0
    return-void
.end method
