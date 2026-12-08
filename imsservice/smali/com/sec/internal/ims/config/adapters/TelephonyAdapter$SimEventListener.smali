.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;
.super Lcom/sec/internal/ims/imsservice/ISimEventListener;
.source "TelephonyAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ISimEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
    .param p2, "x1"    # Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$1;

    .line 581
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V

    return-void
.end method


# virtual methods
.method public onReady(IZ)V
    .locals 3
    .param p1, "subId"    # I
    .param p2, "absent"    # Z

    .line 584
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReady: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " absent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    if-eqz p2, :cond_0

    .line 586
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$300(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    move-result-object v0

    instance-of v0, v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;

    if-eqz v0, :cond_1

    .line 587
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;

    invoke-direct {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;-><init>()V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$302(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    goto :goto_0

    .line 590
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$300(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    move-result-object v0

    instance-of v0, v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;

    if-eqz v0, :cond_1

    .line 591
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$SimEventListener;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    new-instance v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;-><init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$302(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;)Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;

    .line 594
    :cond_1
    :goto_0
    return-void
.end method
