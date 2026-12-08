.class Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$1;
.super Ljava/lang/Object;
.source "PopupTMOJansky.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;

    .line 52
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "arg0"    # Landroid/content/DialogInterface;
    .param p2, "arg1"    # I

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky$1;->this$0:Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;

    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/app/jansky/popup/PopupTMOJansky;->finish()V

    .line 57
    return-void
.end method
