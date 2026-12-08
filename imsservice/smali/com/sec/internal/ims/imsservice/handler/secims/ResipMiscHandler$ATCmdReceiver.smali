.class Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$ATCmdReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ResipMiscHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ATCmdReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$ATCmdReceiver;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$1;

    .line 80
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$ATCmdReceiver;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 83
    if-eqz p1, :cond_c

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 88
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 89
    .local v0, "action":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Receive Action "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 93
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Factory intent doesn\'t have ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$200()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    return-void

    .line 97
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 98
    .local v1, "command":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Factory intent doesn\'t have value"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    return-void

    .line 103
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    .line 104
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 105
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v3, :cond_3

    .line 106
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 109
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Factory intent command "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    const/4 v4, 0x1

    .line 112
    .local v4, "result":Z
    const-string v5, ""

    .line 114
    .local v5, "resultString":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$300()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_5

    .line 115
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v6, :cond_4

    .line 116
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    const-string v8, "SMS_SETTING"

    invoke-virtual {v6, v8, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isDefaultDmValue(Ljava/lang/String;I)Z

    move-result v4

    .line 119
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$400()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 120
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$500()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v8, "OMADM_VALUE"

    if-eqz v6, :cond_7

    .line 121
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v6, :cond_6

    .line 122
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6, v8, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isDefaultDmValue(Ljava/lang/String;I)Z

    move-result v4

    .line 125
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$600()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 126
    :cond_7
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$700()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 127
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v6, :cond_8

    .line 128
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6, v8, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->setDefaultDmValue(Ljava/lang/String;I)Z

    move-result v4

    .line 131
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$600()Ljava/lang/String;

    move-result-object v5

    .line 136
    :goto_0
    if-eqz v4, :cond_9

    .line 137
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$800()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 139
    :cond_9
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$900()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 142
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$1000()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 144
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler$ATCmdReceiver;->this$0:Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;

    invoke-static {v6, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$1100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;Ljava/lang/String;)V

    goto :goto_2

    .line 133
    :cond_a
    return-void

    .line 146
    .end local v1    # "command":Ljava/lang/String;
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v4    # "result":Z
    .end local v5    # "resultString":Ljava/lang/String;
    :cond_b
    :goto_2
    return-void

    .line 84
    .end local v0    # "action":Ljava/lang/String;
    :cond_c
    :goto_3
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipMiscHandler;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wrong Event Ignore."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return-void
.end method
