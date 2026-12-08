.class public final Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;
.super Lcom/sec/internal/ims/xdm/event/XdmBaseParams;
.source "XdmModifyContactParams.java"


# instance fields
.field public final mAccessToken:Ljava/lang/String;

.field public final mAssociatedIds:Ljava/lang/String;

.field public final mContact:Lcom/sec/internal/ims/scab/Contact;

.field public final mContactId:Ljava/lang/String;

.field public final mEtag:Ljava/lang/String;

.field public final mUuid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/scab/Contact;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "xui"    # Ljava/lang/String;
    .param p2, "contactId"    # Ljava/lang/String;
    .param p3, "uuid"    # Ljava/lang/String;
    .param p4, "etag"    # Ljava/lang/String;
    .param p5, "contact"    # Lcom/sec/internal/ims/scab/Contact;
    .param p6, "callback"    # Landroid/os/Message;
    .param p7, "accessToken"    # Ljava/lang/String;
    .param p8, "associatedIds"    # Ljava/lang/String;

    .line 29
    invoke-direct {p0, p1, p6}, Lcom/sec/internal/ims/xdm/event/XdmBaseParams;-><init>(Ljava/lang/String;Landroid/os/Message;)V

    .line 30
    iput-object p2, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContactId:Ljava/lang/String;

    .line 31
    iput-object p3, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mUuid:Ljava/lang/String;

    .line 32
    iput-object p4, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mEtag:Ljava/lang/String;

    .line 33
    iput-object p5, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContact:Lcom/sec/internal/ims/scab/Contact;

    .line 34
    iput-object p7, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAccessToken:Ljava/lang/String;

    .line 35
    iput-object p8, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAssociatedIds:Ljava/lang/String;

    .line 36
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XdmModifyContactParams [mXui = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mXui:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContactId ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mUuid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mUuid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mEtag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mEtag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mContact = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mContact:Lcom/sec/internal/ims/scab/Contact;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCallback = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mCallback:Landroid/os/Message;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAccessToken = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAccessToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAssociatedIds = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;->mAssociatedIds:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
