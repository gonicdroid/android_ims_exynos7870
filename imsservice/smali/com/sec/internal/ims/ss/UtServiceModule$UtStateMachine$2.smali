.class Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;
.super Ljava/lang/Object;
.source "UtServiceModule.java"

# interfaces
.implements Landroid/content/ServiceConnection;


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
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1205
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 1208
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "UtServiceModule"

    const-string v2, "connected"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1209
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {p2}, Lcom/sec/vsim/attsoftphone/ISoftphoneService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/vsim/attsoftphone/ISoftphoneService;)Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    .line 1210
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->connected()V

    .line 1211
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$802(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 1212
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Softphone Service bind"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$800(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1213
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 1217
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "UtServiceModule"

    const-string v2, "Disconnected"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1218
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$2;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$702(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/vsim/attsoftphone/ISoftphoneService;)Lcom/sec/vsim/attsoftphone/ISoftphoneService;

    .line 1219
    return-void
.end method
