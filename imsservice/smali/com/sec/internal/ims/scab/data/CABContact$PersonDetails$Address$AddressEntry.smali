.class public Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;
.super Ljava/lang/Object;
.source "CABContact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AddressEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;
    }
.end annotation


# instance fields
.field public mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:addr-details"
    .end annotation
.end field

.field public mFormattedAddress:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:addr-string"
    .end annotation
.end field

.field public mLabel:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:label"
    .end annotation
.end field

.field public mPref:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "@pref"
    .end annotation
.end field

.field public mType:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "@addr-type"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mType:Ljava/lang/String;

    .line 133
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mPref:Ljava/lang/String;

    .line 135
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mFormattedAddress:Ljava/lang/String;

    .line 137
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    .line 139
    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mLabel:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AddressEntry [mType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mLabel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFormattedAddress = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mFormattedAddress:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAddressDetail = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry;->mAddressDetail:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
