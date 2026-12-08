.class public Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;
.super Ljava/lang/Object;
.source "CABContact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Locality"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;
    }
.end annotation


# instance fields
.field public mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:locality-name"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;->mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Locality [mLocalityName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality;->mLocalityName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Locality$LocalityName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
