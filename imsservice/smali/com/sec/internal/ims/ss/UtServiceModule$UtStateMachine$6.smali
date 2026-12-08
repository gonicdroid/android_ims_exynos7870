.class Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;
.super Landroid/database/ContentObserver;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    .param p2, "x0"    # Landroid/os/Handler;

    .line 4131
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 3
    .param p1, "selfChange"    # Z

    .line 4134
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v0, v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 4136
    .local v0, "airPlaneModeOn":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AirpalneModeObserver onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4137
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$6;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->onAirplaneModeChanged(I)V

    .line 4138
    return-void
.end method
