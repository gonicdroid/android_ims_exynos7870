.class Lcom/sec/internal/ims/im/ImModule$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ImModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/im/ImModule;->setNetworkCallback(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/ImModule;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/im/ImModule;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/im/ImModule;

    .line 5747
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    iput p2, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 3
    .param p1, "network"    # Landroid/net/Network;

    .line 5750
    iget v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 5751
    return-void

    .line 5753
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "INET  : onAvailable, phoneId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5754
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->access$102(Lcom/sec/internal/ims/im/ImModule;Z)Z

    .line 5755
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImModule;->access$200(Lcom/sec/internal/ims/im/ImModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5756
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    const/16 v1, 0x1c

    iget v2, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    .line 5758
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 5757
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 5756
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->sendMessage(Landroid/os/Message;)Z

    .line 5760
    :cond_1
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 4
    .param p1, "network"    # Landroid/net/Network;

    .line 5764
    iget v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 5765
    return-void

    .line 5767
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImModule;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "INET : onLost, phoneId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5768
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->access$102(Lcom/sec/internal/ims/im/ImModule;Z)Z

    .line 5769
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImModule;->access$200(Lcom/sec/internal/ims/im/ImModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5771
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImModule$1;->this$0:Lcom/sec/internal/ims/im/ImModule;

    const/16 v1, 0x1d

    iget v2, p0, Lcom/sec/internal/ims/im/ImModule$1;->val$phoneId:I

    .line 5772
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    .line 5771
    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 5775
    :cond_1
    return-void
.end method
