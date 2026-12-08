.class Lcom/sec/internal/ims/scab/CABServiceModule$7;
.super Ljava/lang/Object;
.source "CABServiceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;->onUploadContacts(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

.field final synthetic val$contactIds:Ljava/util/List;

.field final synthetic val$requestClientId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 658
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->val$contactIds:Ljava/util/List;

    iput-object p3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->val$requestClientId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 661
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$600(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->val$contactIds:Ljava/util/List;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->val$requestClientId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addConsumerContactsForFullUpload(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;

    move-result-object v0

    .line 662
    .local v0, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;->mRanges:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1400(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 663
    .local v1, "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    new-instance v2, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 664
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1500(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1600(Lcom/sec/internal/ims/scab/CABServiceModule;)Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    iget v7, v0, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;->mRequestId:I

    .line 665
    const/4 v11, -0x1

    const/4 v8, 0x6

    invoke-virtual {v3, v8, v7, v11, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 666
    invoke-static {v3, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1700(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-static {v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$1800(Lcom/sec/internal/ims/scab/CABServiceModule;)Ljava/lang/String;

    move-result-object v10

    const/4 v7, 0x0

    move-object v3, v2

    move-object v4, v5

    move-object v5, v1

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    .local v2, "uploadParams":Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$7;->this$0:Lcom/sec/internal/ims/scab/CABServiceModule;

    iget v4, v0, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;->mRequestId:I

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v4, v11, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 669
    invoke-static {}, Lcom/sec/internal/ims/scab/CABServiceModule;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    return-void
.end method
