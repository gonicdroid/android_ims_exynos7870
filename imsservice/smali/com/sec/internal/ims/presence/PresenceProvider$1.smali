.class Lcom/sec/internal/ims/presence/PresenceProvider$1;
.super Ljava/lang/Object;
.source "PresenceProvider.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/presence/PresenceProvider;->onCreate()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/presence/PresenceProvider;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/presence/PresenceProvider;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/presence/PresenceProvider;

    .line 80
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceProvider$1;->this$0:Lcom/sec/internal/ims/presence/PresenceProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 84
    const-string v0, "PresenceProvider"

    const-string v1, "Connected to SocialPresenceService."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider$1;->this$0:Lcom/sec/internal/ims/presence/PresenceProvider;

    invoke-static {p2}, Lcom/sec/ims/presence/IPresenceService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sec/ims/presence/IPresenceService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/presence/PresenceProvider;->access$002(Lcom/sec/internal/ims/presence/PresenceProvider;Lcom/sec/ims/presence/IPresenceService;)Lcom/sec/ims/presence/IPresenceService;

    .line 87
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 91
    const-string v0, "PresenceProvider"

    const-string v1, "Disconnected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceProvider$1;->this$0:Lcom/sec/internal/ims/presence/PresenceProvider;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/presence/PresenceProvider;->access$002(Lcom/sec/internal/ims/presence/PresenceProvider;Lcom/sec/ims/presence/IPresenceService;)Lcom/sec/ims/presence/IPresenceService;

    .line 93
    return-void
.end method
