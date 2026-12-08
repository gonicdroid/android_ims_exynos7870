.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;
.super Ljava/lang/Object;
.source "RegistrationGovernorCmcc.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;->onPackageDataCleared(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    .line 92
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 95
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 96
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 95
    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCmcc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 96
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 95
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 97
    return-void
.end method
