.class Lcom/sec/internal/ims/options/CapabilityProvider$1$1;
.super Lcom/sec/ims/options/ICapabilityServiceEventListener$Stub;
.source "CapabilityProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityProvider$1;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityProvider$1;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/options/CapabilityProvider$1;

    .line 159
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    invoke-direct {p0}, Lcom/sec/ims/options/ICapabilityServiceEventListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;)V
    .locals 7
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/options/Capabilities;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 163
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCapabilitiesChanged: uris "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    if-nez p1, :cond_0

    .line 165
    return-void

    .line 168
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 169
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v3, v3, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$100(Lcom/sec/internal/ims/options/CapabilityProvider;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/UriUtil;->equals(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 170
    const/4 v3, 0x1

    sput-boolean v3, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_ish:Z

    .line 171
    sput-boolean v3, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    .line 172
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v3, v3, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$200(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    .line 175
    :cond_1
    const/4 v3, 0x0

    .line 176
    .local v3, "found":Lcom/sec/ims/util/ImsUri;
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v4, v4, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$300(Lcom/sec/internal/ims/options/CapabilityProvider;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    .line 177
    .local v5, "pendingUri":Lcom/sec/ims/util/ImsUri;
    invoke-static {v5, v2}, Lcom/sec/internal/ims/util/UriUtil;->equals(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 178
    move-object v3, v5

    .line 179
    goto :goto_2

    .line 181
    .end local v5    # "pendingUri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_1

    .line 183
    :cond_3
    :goto_2
    if-eqz v3, :cond_4

    .line 184
    const-string v4, "onCapabilitiesChanged: Got async capabilities result. wake up."

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v4, v4, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$300(Lcom/sec/internal/ims/options/CapabilityProvider;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v4, v4, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$400(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    .line 191
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v4, v4, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v4, v2}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$500(Lcom/sec/internal/ims/options/CapabilityProvider;Lcom/sec/ims/util/ImsUri;)V

    .line 192
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "found":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 193
    :cond_5
    return-void
.end method

.method public onCapabilityAndAvailabilityPublished(I)V
    .locals 0
    .param p1, "errorCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 215
    return-void
.end method

.method public onMultipleCapabilitiesChanged(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Ljava/util/List<",
            "Lcom/sec/ims/options/Capabilities;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 200
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local p2, "capexList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    return-void
.end method

.method public onOwnCapabilitiesChanged()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 204
    const-string v0, "CapabilityProvider"

    const-string v1, "onOwnCapabilityChanged:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v0, 0x1

    sput-boolean v0, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_ish:Z

    .line 206
    sput-boolean v0, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    .line 207
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$600(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider$1$1;->this$1:Lcom/sec/internal/ims/options/CapabilityProvider$1;

    iget-object v0, v0, Lcom/sec/internal/ims/options/CapabilityProvider$1;->this$0:Lcom/sec/internal/ims/options/CapabilityProvider;

    invoke-static {v0}, Lcom/sec/internal/ims/options/CapabilityProvider;->access$200(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    .line 209
    return-void
.end method
