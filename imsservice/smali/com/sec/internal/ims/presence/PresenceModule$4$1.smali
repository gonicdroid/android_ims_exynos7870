.class Lcom/sec/internal/ims/presence/PresenceModule$4$1;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/presence/PresenceModule$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/presence/PresenceModule$4;

.field final synthetic val$presInfo:Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule$4;Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/presence/PresenceModule$4;

    .line 478
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->this$1:Lcom/sec/internal/ims/presence/PresenceModule$4;

    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->val$presInfo:Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 481
    new-instance v0, Lcom/sec/internal/ims/presence/PresenceUploader;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->this$1:Lcom/sec/internal/ims/presence/PresenceModule$4;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$4;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->val$presInfo:Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mXcapRootUri:Ljava/lang/String;

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->val$presInfo:Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserName:Ljava/lang/String;

    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule$4$1;->val$presInfo:Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserPwd:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/presence/PresenceUploader;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    .local v0, "uploader":Lcom/sec/internal/ims/presence/PresenceUploader;
    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceUploader;->upload()Z

    .line 484
    return-void
.end method
