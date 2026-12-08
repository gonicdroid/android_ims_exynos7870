.class Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;
.super Landroid/database/ContentObserver;
.source "RegistrationObserverManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ImsServiceSwitchObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;Landroid/os/Handler;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 474
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;

    .line 475
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 476
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 2
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 480
    const-string v0, "RegiObsMgr"

    const-string v1, "ImsServiceSwitch updated."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    if-eqz p2, :cond_0

    .line 482
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 483
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager$ImsServiceSwitchObserver;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/RegistrationObserverManager;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsSettingUpdated(I)V

    .line 485
    .end local v0    # "phoneId":I
    :cond_0
    return-void
.end method
