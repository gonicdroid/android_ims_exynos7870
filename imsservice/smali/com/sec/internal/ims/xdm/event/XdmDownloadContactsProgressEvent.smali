.class public Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;
.super Ljava/lang/Object;
.source "XdmDownloadContactsProgressEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;
    }
.end annotation


# instance fields
.field public mContacts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation
.end field

.field public mState:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;Ljava/util/List;)V
    .locals 0
    .param p1, "state"    # Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;)V"
        }
    .end annotation

    .line 15
    .local p2, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mState:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    .line 17
    iput-object p2, p0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mContacts:Ljava/util/List;

    .line 18
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "XdmDownloadContactProgressEvent [mState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mState:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mContacts.size() = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mContacts:Ljava/util/List;

    .line 24
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 22
    return-object v0
.end method
