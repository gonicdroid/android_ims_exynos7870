.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;
.super Ljava/lang/Object;
.source "RegistrationGovernorRcsJibe.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->onPackageDataCleared(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    .line 229
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 232
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    iget-object v1, v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 233
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    iget-object v3, v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 232
    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;->this$0:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;

    iget-object v2, v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 233
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 232
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 234
    return-void
.end method
