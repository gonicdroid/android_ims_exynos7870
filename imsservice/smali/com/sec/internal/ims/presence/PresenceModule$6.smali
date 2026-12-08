.class Lcom/sec/internal/ims/presence/PresenceModule$6;
.super Ljava/lang/Object;
.source "PresenceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/presence/PresenceModule;->processDeregistered(Lcom/sec/ims/ImsRegistration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceModule;

.field final synthetic val$regiInfo:Lcom/sec/ims/ImsRegistration;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 615
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 619
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->val$regiInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    .line 620
    .local v1, "phoneId":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "processDeregistered: profile "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceModule"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 622
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0xf

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 623
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 624
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x12

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 625
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x21

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 626
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x25

    invoke-virtual {v2, v4, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 628
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 629
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/presence/PresenceModule;->access$200(Lcom/sec/internal/ims/presence/PresenceModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v4, 0x0

    iput-object v4, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    .line 630
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    iput-object v4, v2, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 631
    invoke-static {v2}, Lcom/sec/internal/ims/presence/PresenceModule;->access$200(Lcom/sec/internal/ims/presence/PresenceModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-boolean v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    .line 632
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule$6;->this$0:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->access$600(Lcom/sec/internal/ims/presence/PresenceModule;I)V

    .line 633
    return-void
.end method
