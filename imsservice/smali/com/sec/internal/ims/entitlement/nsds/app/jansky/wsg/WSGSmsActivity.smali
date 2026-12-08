.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;
.super Landroid/app/Activity;
.source "WSGSmsActivity.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "WSGSmsActivity"


# instance fields
.field private mAction:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private performAction()V
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "perform action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->mAction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WSGSmsActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 43
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->mAction:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 44
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 45
    return-void
.end method

.method private showSetNameDialog()V
    .locals 3

    .line 28
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;-><init>()V

    .line 29
    .local v0, "dialog":Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "WSGSMSCodeDialog"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 30
    return-void
.end method


# virtual methods
.method public onCodeSetted(Ljava/lang/String;)V
    .locals 2
    .param p1, "enteredCode"    # Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "perform action based on the intent received for launching this activity: entered code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WSGSmsActivity"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->performAction()V

    .line 37
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->finish()V

    .line 38
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 21
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_0

    .line 22
    const-string v1, "action_name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->mAction:Ljava/lang/String;

    .line 24
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSmsActivity;->showSetNameDialog()V

    .line 25
    return-void
.end method
