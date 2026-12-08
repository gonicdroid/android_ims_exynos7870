.class Lcom/sec/internal/ims/presence/PresenceModule$3;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/presence/PresenceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 303
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$3;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 4

    .line 306
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$3;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(I)V

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$3;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->sendEmptyMessageDelayed(IJ)Z

    .line 308
    return-void
.end method
