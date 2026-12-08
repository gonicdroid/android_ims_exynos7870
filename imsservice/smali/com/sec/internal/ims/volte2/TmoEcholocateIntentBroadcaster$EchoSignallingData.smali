.class Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;
.super Ljava/lang/Object;
.source "TmoEcholocateIntentBroadcaster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EchoSignallingData"
.end annotation


# instance fields
.field private networkBand:Ljava/lang/String;

.field private networkSignal:Ljava/lang/String;

.field private networkType:Ljava/lang/String;

.field private signalMsg:Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;

.field private time:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p2, "signalMsg"    # Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;
    .param p3, "networkBand"    # Ljava/lang/String;
    .param p4, "networkSignal"    # Ljava/lang/String;
    .param p5, "networkType"    # Ljava/lang/String;
    .param p6, "time"    # Ljava/lang/String;

    .line 76
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->this$0:Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->signalMsg:Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;

    .line 78
    iput-object p3, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkBand:Ljava/lang/String;

    .line 79
    iput-object p4, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkSignal:Ljava/lang/String;

    .line 80
    iput-object p5, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkType:Ljava/lang/String;

    .line 81
    iput-object p6, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->time:Ljava/lang/String;

    .line 82
    return-void
.end method


# virtual methods
.method public getNetworkBand()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkBand:Ljava/lang/String;

    return-object v0
.end method

.method public getNetworkSignal()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkSignal:Ljava/lang/String;

    return-object v0
.end method

.method public getNetworkType()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->networkType:Ljava/lang/String;

    return-object v0
.end method

.method public getSignalMsg()Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->signalMsg:Lcom/sec/internal/ims/volte2/data/EcholocateEvent$EcholocateSignalMessage;

    return-object v0
.end method

.method public getTime()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/TmoEcholocateIntentBroadcaster$EchoSignallingData;->time:Ljava/lang/String;

    return-object v0
.end method
