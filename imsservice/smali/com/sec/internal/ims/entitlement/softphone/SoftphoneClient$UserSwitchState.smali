.class Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;
.super Lcom/sec/internal/ims/util/State;
.source "SoftphoneClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UserSwitchState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V
    .locals 0

    .line 3191
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;
    .param p2, "x1"    # Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$1;

    .line 3191
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;-><init>(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 3194
    const/4 v0, 0x1

    .line 3195
    .local v0, "retVal":Z
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    iget-object v1, v1, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$10800(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/IState;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", msg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 3196
    iget v1, p1, Landroid/os/Message;->what:I

    const/16 v2, 0x3f9

    if-eq v1, v2, :cond_2

    const/16 v2, 0x402

    if-eq v1, v2, :cond_1

    const/16 v2, 0x408

    if-eq v1, v2, :cond_0

    .line 3212
    const/4 v0, 0x0

    goto :goto_0

    .line 3202
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$2600(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Lcom/sec/internal/ims/util/State;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$10900(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Lcom/sec/internal/ims/util/IState;)V

    .line 3203
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4000()[J

    move-result-object v1

    const/4 v2, 0x0

    aget-wide v7, v1, v2

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$4100(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;ZZIJI)V

    .line 3204
    goto :goto_0

    .line 3198
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient$UserSwitchState;->this$0:Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;

    invoke-static {v1}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$400(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;->access$700(Lcom/sec/internal/ims/entitlement/softphone/SoftphoneClient;Ljava/lang/String;I)V

    .line 3199
    goto :goto_0

    .line 3209
    :cond_2
    nop

    .line 3216
    :goto_0
    return v0
.end method
