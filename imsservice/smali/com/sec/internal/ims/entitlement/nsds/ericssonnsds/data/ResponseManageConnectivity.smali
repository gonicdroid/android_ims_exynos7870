.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
.source "ResponseManageConnectivity.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public certificate:Ljava/lang/String;

.field public deviceConfig:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "device-config"
    .end annotation
.end field

.field public epdgAddresses:Ljava/util/ArrayList;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "epdg-addresses"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public serviceNames:Ljava/util/ArrayList;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "service-names"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceName;",
            ">;"
        }
    .end annotation
.end field

.field public sessionCookie:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "session-cookie"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 102
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 0
    .param p1, "in"    # Landroid/os/Parcel;

    .line 27
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;-><init>(Landroid/os/Parcel;)V

    .line 28
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->readFromParcel(Landroid/os/Parcel;)V

    .line 29
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 63
    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->certificate:Ljava/lang/String;

    goto :goto_0

    .line 35
    :cond_0
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->certificate:Ljava/lang/String;

    .line 37
    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-ne v0, v1, :cond_1

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->epdgAddresses:Ljava/util/ArrayList;

    .line 39
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->epdgAddresses:Ljava/util/ArrayList;

    invoke-virtual {p1, v0, v2}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;)V

    goto :goto_1

    .line 41
    :cond_1
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->epdgAddresses:Ljava/util/ArrayList;

    .line 43
    :goto_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-ne v0, v1, :cond_2

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    .line 45
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ServiceName;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->readTypedList(Ljava/util/List;Landroid/os/Parcelable$Creator;)V

    goto :goto_2

    .line 47
    :cond_2
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    .line 49
    :goto_2
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-ne v0, v1, :cond_3

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    goto :goto_3

    .line 52
    :cond_3
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    .line 54
    :goto_3
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-ne v0, v1, :cond_4

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->sessionCookie:Ljava/lang/String;

    goto :goto_4

    .line 57
    :cond_4
    iput-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->sessionCookie:Ljava/lang/String;

    .line 59
    :goto_4
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 68
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->writeToParcel(Landroid/os/Parcel;I)V

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->certificate:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 71
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeByte(B)V

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->certificate:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 76
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->epdgAddresses:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 77
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_1

    .line 79
    :cond_1
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeByte(B)V

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->epdgAddresses:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 82
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    .line 83
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_2

    .line 85
    :cond_2
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeByte(B)V

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->serviceNames:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 88
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 89
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_3

    .line 91
    :cond_3
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeByte(B)V

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->deviceConfig:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    :goto_3
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->sessionCookie:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 95
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    goto :goto_4

    .line 97
    :cond_4
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeByte(B)V

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/ResponseManageConnectivity;->sessionCookie:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 100
    :goto_4
    return-void
.end method
