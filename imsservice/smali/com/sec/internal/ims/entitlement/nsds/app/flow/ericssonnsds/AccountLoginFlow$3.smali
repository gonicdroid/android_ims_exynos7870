.class Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$3;
.super Ljava/lang/Object;
.source "AccountLoginFlow.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/GetConsumerProfileListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->getConsumerProfile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    .line 213
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUserProfileUpdated(Z)V
    .locals 3
    .param p1, "success"    # Z

    .line 216
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUserProfileUpdated: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow$3;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/flow/ericssonnsds/AccountLoginFlow;->sendEmptyMessage(I)Z

    .line 218
    return-void
.end method
