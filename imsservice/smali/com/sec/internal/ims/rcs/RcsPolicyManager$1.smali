.class Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;
.super Landroid/database/ContentObserver;
.source "RcsPolicyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/rcs/RcsPolicyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/rcs/RcsPolicyManager;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/rcs/RcsPolicyManager;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/rcs/RcsPolicyManager;
    .param p2, "x0"    # Landroid/os/Handler;

    .line 84
    iput-object p1, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;->this$0:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 3
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 87
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 88
    .local v0, "phoneId":I
    invoke-virtual {p2}, Landroid/net/Uri;->getFragment()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 89
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "query : Exist simslot on uri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RcsPolicyMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->access$000()Landroid/content/UriMatcher;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 101
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;->this$0:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->access$300(Lcom/sec/internal/ims/rcs/RcsPolicyManager;I)V

    goto :goto_0

    .line 98
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;->this$0:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-static {v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->access$200(Lcom/sec/internal/ims/rcs/RcsPolicyManager;)V

    .line 99
    goto :goto_0

    .line 95
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;->this$0:Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->access$100(Lcom/sec/internal/ims/rcs/RcsPolicyManager;I)V

    .line 96
    nop

    .line 104
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
