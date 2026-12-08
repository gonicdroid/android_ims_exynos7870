.class public Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;
.super Ljava/lang/Object;
.source "CABContact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/data/CABContact;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PersonDetails"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;,
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;,
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;,
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;
    }
.end annotation


# instance fields
.field public mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:address"
    .end annotation
.end field

.field public mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:comm-addr"
    .end annotation
.end field

.field public mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:name"
    .end annotation
.end field

.field public mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:organization-list"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;

    .line 78
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;

    .line 80
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    .line 82
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PersonDetails [mName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Name;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAddress = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mAddress:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCommAddr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mCommAddr:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$CommAddr;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mOrganList = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails;->mOrganList:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$OrganList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
