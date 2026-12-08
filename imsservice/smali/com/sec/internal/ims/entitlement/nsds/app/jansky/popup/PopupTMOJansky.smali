.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;
.super Landroid/app/Activity;
.source "PopupTMOJansky.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mInstallMsg:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 0

    .line 81
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    .line 82
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 24
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->requestWindowFeature(I)Z

    .line 27
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 28
    .local v0, "intent":Landroid/content/Intent;
    const/4 v1, 0x0

    const-string v2, "nsds_service_enabled"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->mInstallMsg:Z

    .line 29
    const v2, 0x7f040003

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->setContentView(I)V

    .line 30
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->showDialog(I)V

    .line 31
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 7
    .param p1, "id"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 47
    .local v0, "res":Landroid/content/res/Resources;
    iget-boolean v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->mInstallMsg:Z

    if-eqz v1, :cond_0

    const v1, 0x7f060032

    goto :goto_0

    :cond_0
    const v1, 0x7f060033

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 50
    .local v1, "msg":Ljava/lang/String;
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 51
    .local v2, "builder":Landroid/app/AlertDialog$Builder;
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 52
    const v4, 0x7f060004

    new-instance v5, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$1;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;)V

    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 59
    new-instance v4, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$2;

    invoke-direct {v4, p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$2;-><init>(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;)V

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 67
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 68
    .local v4, "d":Landroid/app/AlertDialog;
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    const/16 v6, 0x7d9

    invoke-virtual {v5, v6}, Landroid/view/Window;->setType(I)V

    .line 69
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 71
    return-object v4
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "arg0"    # Landroid/content/DialogInterface;

    .line 76
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->finish()V

    .line 77
    return-void
.end method
