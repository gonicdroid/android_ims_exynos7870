.class public Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;
.super Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;
.source "Response3gppAuthentication.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public akaChallenge:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "aka-challenge"
    .end annotation
.end field

.field public akaToken:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "aka-token"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1
    .param p1, "in"    # Landroid/os/Parcel;

    .line 20
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;-><init>(Landroid/os/Parcel;)V

    .line 21
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaChallenge:Ljava/lang/String;

    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    .line 23
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 27
    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 32
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/NSDSResponse;->writeToParcel(Landroid/os/Parcel;I)V

    .line 33
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaChallenge:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/data/Response3gppAuthentication;->akaToken:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 35
    return-void
.end method
