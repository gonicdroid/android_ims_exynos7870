.class Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;
.super Ljava/lang/Object;
.source "ResipRegistrationManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->onUpdatePani(Lcom/sec/internal/ims/imsservice/UserAgent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

.field final synthetic val$ua:Lcom/sec/internal/ims/imsservice/UserAgent;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

    .line 1225
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;->this$1:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;->val$ua:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1228
    const-string v0, "ResipRegiMgr"

    const-string v1, "Sync CellInfo with RIL"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;->this$1:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAllCellInfo()Ljava/util/List;

    .line 1230
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;->this$1:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1;->this$0:Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager$1$1;->val$ua:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getCellLocation(IZ)Landroid/telephony/CellLocation;

    .line 1231
    return-void
.end method
