.class Lcom/sec/internal/ims/options/OptionsModule$1;
.super Ljava/lang/Object;
.source "OptionsModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/OptionsRequestController$IOptionsEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/OptionsModule;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/OptionsModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/OptionsModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/OptionsModule;

    .line 78
    iput-object p1, p0, Lcom/sec/internal/ims/options/OptionsModule$1;->this$0:Lcom/sec/internal/ims/options/OptionsModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilityUpdate(Lcom/sec/internal/ims/options/OptionsEvent;)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/options/OptionsEvent;

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/options/OptionsModule$1;->this$0:Lcom/sec/internal/ims/options/OptionsModule;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/options/OptionsModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/OptionsModule;->sendMessage(Landroid/os/Message;)Z

    .line 82
    return-void
.end method
