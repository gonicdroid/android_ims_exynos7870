.class public Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;
.super Ljava/lang/Object;
.source "CABContact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Region"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;
    }
.end annotation


# instance fields
.field public mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "pcc:region-name"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;->mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Region [mRegionName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region;->mRegionName:Lcom/sec/internal/ims/scab/data/CABContact$PersonDetails$Address$AddressEntry$AddressDetail$Region$RegionName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
