.class public Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;
.super Landroid/app/DialogFragment;
.source "WSGSMSCodeDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "WSGSMSCodeDialogFragment"


# instance fields
.field private btnDone:Landroid/widget/Button;

.field private callback:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;

.field private txtSmsCode:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 33
    return-void
.end method


# virtual methods
.method public onAttach(Landroid/app/Activity;)V
    .locals 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 37
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onAttach(Landroid/app/Activity;)V

    .line 40
    :try_start_0
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->callback:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    goto :goto_0

    .line 41
    :catch_0
    move-exception v0

    .line 42
    .local v0, "e":Ljava/lang/ClassCastException;
    const-string v1, "WSGSMSCodeDialogFragment"

    const-string v2, "The MainActivity should implement the OnSmsCodeSettedCallback interface"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-virtual {v0}, Ljava/lang/ClassCastException;->printStackTrace()V

    .line 46
    .end local v0    # "e":Ljava/lang/ClassCastException;
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->txtSmsCode:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 68
    .local v0, "name":Landroid/text/Editable;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 70
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->callback:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment$OnSmsCodeSettedCallback;->onCodeSetted(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->dismiss()V

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 73
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "You should enter SMS code !"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 74
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 76
    :cond_1
    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .line 51
    const/high16 v0, 0x7f040000

    invoke-virtual {p1, v0, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 52
    .local v0, "view":Landroid/view/View;
    const v1, 0x7f020009

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->txtSmsCode:Landroid/widget/EditText;

    .line 53
    const/high16 v1, 0x7f020000

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->btnDone:Landroid/widget/Button;

    .line 56
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    const-string v2, "Enter SMS Code"

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 58
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->btnDone:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/wsg/WSGSMSCodeDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 62
    :cond_0
    return-object v0
.end method
