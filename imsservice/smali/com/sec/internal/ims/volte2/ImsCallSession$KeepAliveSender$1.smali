.class Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;
.super Ljava/lang/Object;
.source "ImsCallSession.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    .line 7954
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 7958
    const v0, 0xafd8

    .line 7959
    .local v0, "srcPort":I
    const/4 v1, 0x0

    .line 7961
    .local v1, "s":Ljava/net/DatagramSocket;
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/net/DatagramSocket;

    const v4, 0xafd8

    invoke-direct {v3, v4}, Ljava/net/DatagramSocket;-><init>(I)V

    move-object v1, v3

    .line 7962
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v3, v3, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIpAddr:Ljava/lang/String;

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    .line 7963
    .local v3, "addr":Ljava/net/InetAddress;
    const/4 v4, 0x4

    new-array v4, v4, [B

    const/16 v5, 0xd

    aput-byte v5, v4, v2

    const/4 v6, 0x1

    const/16 v7, 0xa

    aput-byte v7, v4, v6

    const/4 v6, 0x2

    aput-byte v5, v4, v6

    const/4 v5, 0x3

    aput-byte v7, v4, v5

    .line 7967
    .local v4, "dummy":[B
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v5, :cond_0

    .line 7968
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v5, v5, Lcom/sec/internal/ims/volte2/ImsCallSession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/net/Network;->bindSocket(Ljava/net/DatagramSocket;)V

    .line 7971
    :cond_0
    move v5, v2

    .line 7974
    .local v5, "mNeedSend":Z
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_1

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_1

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_2

    :cond_1
    if-eqz v5, :cond_3

    .line 7976
    :cond_2
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "KeepAliveSender: send dummy UDP to ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIpAddr:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "]:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mPort:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ..."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7978
    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v4

    iget-object v8, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget v8, v8, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mPort:I

    invoke-direct {v6, v4, v7, v3, v8}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 7979
    .local v6, "p":Ljava/net/DatagramPacket;
    invoke-virtual {v1, v6}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 7982
    .end local v6    # "p":Ljava/net/DatagramPacket;
    :cond_3
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_5

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VIVA_BAHRAIN:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_5

    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v6, v6, Lcom/sec/internal/ims/volte2/ImsCallSession;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_4

    goto :goto_1

    .line 7985
    :cond_4
    const-wide/16 v6, 0x7d0

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_2

    .line 7983
    :cond_5
    :goto_1
    const-wide/16 v6, 0x1f40

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 7987
    :goto_2
    const/4 v5, 0x1

    .line 7989
    iget-object v6, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-static {v6}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->access$15000(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7990
    :try_start_1
    iget-object v7, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-static {v7}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->access$15100(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 7991
    monitor-exit v6

    goto :goto_3

    .line 7993
    :cond_6
    monitor-exit v6

    goto/16 :goto_0

    :catchall_0
    move-exception v7

    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "srcPort":I
    .end local v1    # "s":Ljava/net/DatagramSocket;
    .end local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;
    :try_start_2
    throw v7
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 7998
    .end local v3    # "addr":Ljava/net/InetAddress;
    .end local v4    # "dummy":[B
    .end local v5    # "mNeedSend":Z
    .restart local v0    # "srcPort":I
    .restart local v1    # "s":Ljava/net/DatagramSocket;
    .restart local p0    # "this":Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;
    :catch_0
    move-exception v3

    .line 7999
    .local v3, "e1":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 7996
    .end local v3    # "e1":Ljava/io/IOException;
    :catch_1
    move-exception v3

    .line 7997
    .local v3, "e1":Ljava/net/SocketException;
    invoke-virtual {v3}, Ljava/net/SocketException;->printStackTrace()V

    .end local v3    # "e1":Ljava/net/SocketException;
    goto :goto_3

    .line 7995
    :catch_2
    move-exception v3

    .line 8000
    :goto_3
    nop

    .line 8002
    :goto_4
    if-eqz v1, :cond_7

    .line 8003
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 8006
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;->this$1:Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->access$15102(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;Z)Z

    .line 8007
    return-void
.end method
