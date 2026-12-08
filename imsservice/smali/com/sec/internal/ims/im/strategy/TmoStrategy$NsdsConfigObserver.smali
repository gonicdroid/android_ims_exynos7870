.class Lcom/sec/internal/ims/im/strategy/TmoStrategy$NsdsConfigObserver;
.super Landroid/database/ContentObserver;
.source "TmoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/TmoStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "NsdsConfigObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/strategy/TmoStrategy;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/im/strategy/TmoStrategy;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/im/strategy/TmoStrategy;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 621
    iput-object p1, p0, Lcom/sec/internal/ims/im/strategy/TmoStrategy$NsdsConfigObserver;->this$0:Lcom/sec/internal/ims/im/strategy/TmoStrategy;

    .line 622
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 623
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2
    .param p1, "selfChange"    # Z

    .line 627
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 628
    const-string v0, "NsdsServiceObserver"

    const-string v1, "onChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/TmoStrategy$NsdsConfigObserver;->this$0:Lcom/sec/internal/ims/im/strategy/TmoStrategy;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/strategy/TmoStrategy;->getNsdsServiceStatus()V

    .line 630
    return-void
.end method
