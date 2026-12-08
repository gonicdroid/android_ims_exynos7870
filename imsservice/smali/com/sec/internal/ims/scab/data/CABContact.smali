.class public Lcom/sec/internal/ims/scab/data/CABContact;
.super Ljava/lang/Object;
.source "CABContact.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;
    }
.end annotation


# instance fields
.field public mContactId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "@id"
    .end annotation
.end field

.field public mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:person-details"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;)V
    .locals 0
    .param p1, "contactId"    # Ljava/lang/String;
    .param p2, "personDetails"    # Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/sec/internal/ims/scab/data/CABContact;->mContactId:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    .line 72
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CABContact [mContactId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact;->mContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPersonDetails = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact;->mPersonDetails:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
