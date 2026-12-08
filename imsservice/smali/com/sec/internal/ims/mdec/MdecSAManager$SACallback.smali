.class Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;
.super Lcom/msc/sa/aidl/ISACallback$Stub;
.source "MdecSAManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/mdec/MdecSAManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SACallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/mdec/MdecSAManager;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/mdec/MdecSAManager;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;->this$0:Lcom/sec/internal/ims/mdec/MdecSAManager;

    invoke-direct {p0}, Lcom/msc/sa/aidl/ISACallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/mdec/MdecSAManager;Lcom/sec/internal/ims/mdec/MdecSAManager$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/mdec/MdecSAManager;
    .param p2, "x1"    # Lcom/sec/internal/ims/mdec/MdecSAManager$1;

    .line 94
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;-><init>(Lcom/sec/internal/ims/mdec/MdecSAManager;)V

    return-void
.end method


# virtual methods
.method public onReceiveAccessToken(IZLandroid/os/Bundle;)V
    .locals 8
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 99
    const-string v0, "MdecSAManager"

    if-nez p3, :cond_0

    .line 100
    const-string v1, "onReceiveAccessToken: resultData is null"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    return-void

    .line 104
    :cond_0
    if-eqz p2, :cond_1

    .line 105
    const-string v1, "access_token"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 106
    .local v1, "accessToken":Ljava/lang/String;
    const-string/jumbo v2, "user_id"

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 107
    .local v2, "userId":Ljava/lang/String;
    const-string v3, "mcc"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 108
    .local v3, "mcc":Ljava/lang/String;
    const-string v4, "api_server_url"

    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 109
    .local v4, "api_server_url":Ljava/lang/String;
    const-string v5, "auth_server_url"

    invoke-virtual {p3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 111
    .local v5, "auth_server_url":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Success to get user id: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " Acess Token: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " api_server_url: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " auth_server_url: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " mcc : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;->this$0:Lcom/sec/internal/ims/mdec/MdecSAManager;

    iget-object v0, v0, Lcom/sec/internal/ims/mdec/MdecSAManager;->mMdecAccountMgr:Lcom/sec/internal/ims/mdec/MdecAccountManager;

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->updateMdecSaInfo(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;->this$0:Lcom/sec/internal/ims/mdec/MdecSAManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSAManager;->access$600(Lcom/sec/internal/ims/mdec/MdecSAManager;)V

    .line 117
    .end local v1    # "accessToken":Ljava/lang/String;
    .end local v2    # "userId":Ljava/lang/String;
    .end local v3    # "mcc":Ljava/lang/String;
    .end local v4    # "api_server_url":Ljava/lang/String;
    .end local v5    # "auth_server_url":Ljava/lang/String;
    nop

    .line 126
    return-void

    .line 118
    :cond_1
    const-string v1, "error_code"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 119
    .local v1, "errorCode":Ljava/lang/String;
    const-string v2, "SAC_0402"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 120
    const-string v2, "Need to Sign In"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_2
    const-string v2, "Error case"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSAManager$SACallback;->this$0:Lcom/sec/internal/ims/mdec/MdecSAManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSAManager;->access$600(Lcom/sec/internal/ims/mdec/MdecSAManager;)V

    .line 124
    return-void
.end method

.method public onReceiveAuthCode(IZLandroid/os/Bundle;)V
    .locals 0
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 144
    return-void
.end method

.method public onReceiveChecklistValidation(IZLandroid/os/Bundle;)V
    .locals 0
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 132
    return-void
.end method

.method public onReceiveDisclaimerAgreement(IZLandroid/os/Bundle;)V
    .locals 0
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 138
    return-void
.end method

.method public onReceivePasswordConfirmation(IZLandroid/os/Bundle;)V
    .locals 0
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 156
    return-void
.end method

.method public onReceiveSCloudAccessToken(IZLandroid/os/Bundle;)V
    .locals 0
    .param p1, "requestID"    # I
    .param p2, "isSuccess"    # Z
    .param p3, "resultData"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 150
    return-void
.end method
