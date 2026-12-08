.class Lcom/sec/internal/ims/config/ConfigModule$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ConfigModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/config/ConfigModule;->createNetworkListener(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/ConfigModule;

.field final synthetic val$networkType:I

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/config/ConfigModule;II)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/config/ConfigModule;

    .line 2360
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    iput p2, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$networkType:I

    iput p3, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$phoneId:I

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 4
    .param p1, "network"    # Landroid/net/Network;

    .line 2363
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigModule;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAvailable : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " networkType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$networkType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2365
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    iget v1, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$phoneId:I

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$networkType:I

    .line 2366
    const/16 v3, 0x19

    invoke-virtual {v0, v3, v1, v2, p1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2365
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 2368
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 4
    .param p1, "network"    # Landroid/net/Network;

    .line 2372
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigModule;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLost : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " networkType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$networkType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2373
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->this$0:Lcom/sec/internal/ims/config/ConfigModule;

    iget v1, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$phoneId:I

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule$1;->val$networkType:I

    const/16 v3, 0x1a

    invoke-virtual {v0, v3, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 2374
    return-void
.end method
