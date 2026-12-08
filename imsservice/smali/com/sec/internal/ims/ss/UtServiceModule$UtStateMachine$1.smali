.class Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;
.super Lcom/sec/ims/IImsRegistrationListener$Stub;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 1175
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Lcom/sec/ims/IImsRegistrationListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeregistered(Lcom/sec/ims/ImsRegistration;Lcom/sec/ims/ImsRegistrationError;)V
    .locals 3
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # Lcom/sec/ims/ImsRegistrationError;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1198
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "UtServiceModule"

    const-string v2, "called onDeregistered"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1199
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1200
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->unbindSoftPhoneService()V

    .line 1202
    :cond_0
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1178
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1179
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1180
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v1

    const-string v2, "UtServiceModule"

    const-string v3, "Save the Last URI for SS"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1181
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getimpi(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1182
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 1183
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getimpi(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$600(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1185
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getimpi(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1189
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1190
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->bindSoftPhoneService()V

    .line 1191
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->makeConfig(I)Lcom/sec/internal/ims/ss/UtConfigData;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$1;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->makeFeature(I)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->updateConfig(Lcom/sec/internal/ims/ss/UtConfigData;Lcom/sec/internal/ims/ss/UtFeatureData;)V

    .line 1193
    :cond_2
    return-void
.end method
