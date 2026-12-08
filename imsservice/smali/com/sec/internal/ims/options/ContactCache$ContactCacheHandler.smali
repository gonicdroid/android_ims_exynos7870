.class public Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;
.super Landroid/os/Handler;
.source "ContactCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/ContactCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ContactCacheHandler"
.end annotation


# static fields
.field public static final HANDLE_START_CONTACT_SYNC:I


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/ContactCache;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/options/ContactCache;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 735
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 736
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 740
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_0

    goto :goto_1

    .line 742
    :cond_0
    const-string v0, "ContactCache"

    const-string v1, "HANDLE_START_CONTACT_SYNC : "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->getContactProviderStatus()I

    move-result v1

    .line 744
    .local v1, "contactProviderStatus":I
    if-eqz v1, :cond_2

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 747
    :cond_1
    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 748
    const-string v2, "ContactProvider is in busy state"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    const v0, 0x12060003

    const-string v2, "N,CP:BUSY"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 750
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    goto :goto_1

    .line 746
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$600(Lcom/sec/internal/ims/options/ContactCache;)V

    .line 756
    .end local v1    # "contactProviderStatus":I
    :cond_3
    :goto_1
    return-void
.end method
