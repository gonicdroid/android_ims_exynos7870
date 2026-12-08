.class public Lcom/sec/internal/ims/scab/Contact;
.super Ljava/lang/Object;
.source "Contact.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/Contact$Address;,
        Lcom/sec/internal/ims/scab/Contact$ContactOrg;,
        Lcom/sec/internal/ims/scab/Contact$ContactEmail;,
        Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    }
.end annotation


# instance fields
.field public mAddresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact$Address;",
            ">;"
        }
    .end annotation
.end field

.field public mContactEmails:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact$ContactEmail;",
            ">;"
        }
    .end annotation
.end field

.field public mContactId:Ljava/lang/String;

.field public mContactNumbers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact$ContactNumber;",
            ">;"
        }
    .end annotation
.end field

.field public mContactOrgDetails:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact$ContactOrg;",
            ">;"
        }
    .end annotation
.end field

.field public mDisplayName:Ljava/lang/String;

.field public mFamilyName:Ljava/lang/String;

.field public mGenerationId:Ljava/lang/String;

.field public mGivenName:Ljava/lang/String;

.field public mMiddleName:Ljava/lang/String;

.field public mRawContactId:Ljava/lang/String;

.field public mSource:Ljava/lang/String;

.field public mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "rawContactId"    # Ljava/lang/String;

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactId:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mSource:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    .line 25
    iput-object p1, p0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    .line 26
    return-void
.end method


# virtual methods
.method public addAdddresstoList(Lcom/sec/internal/ims/scab/Contact$Address;)V
    .locals 1
    .param p1, "address"    # Lcom/sec/internal/ims/scab/Contact$Address;

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    return-void
.end method

.method public addContactNumbertoList(Lcom/sec/internal/ims/scab/Contact$ContactNumber;)V
    .locals 1
    .param p1, "contactNumber"    # Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    return-void
.end method

.method public addEmailtoList(Lcom/sec/internal/ims/scab/Contact$ContactEmail;)V
    .locals 1
    .param p1, "contactEmail"    # Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    return-void
.end method

.method public addOrgDetailstoList(Lcom/sec/internal/ims/scab/Contact$ContactOrg;)V
    .locals 1
    .param p1, "orgDetails"    # Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "object"    # Ljava/lang/Object;

    .line 38
    if-ne p1, p0, :cond_0

    .line 39
    const/4 v0, 0x1

    return v0

    .line 41
    :cond_0
    instance-of v0, p1, Lcom/sec/internal/ims/scab/Contact;

    if-nez v0, :cond_1

    .line 42
    const/4 v0, 0x0

    return v0

    .line 45
    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/scab/Contact;

    .line 46
    .local v0, "contact":Lcom/sec/internal/ims/scab/Contact;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    iget-object v2, v0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public hashCode()I
    .locals 4

    .line 30
    const/16 v0, 0x1f

    .line 31
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 32
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/scab/Contact;->mContactId:Ljava/lang/String;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 33
    .end local v1    # "result":I
    .local v2, "result":I
    return v2
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[mRawContactId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSource ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mSource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPrefix="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDisplayName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mFirstName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMiddleName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mLastName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSuffix="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , mContactNumbers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    .line 153
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , mContactEmails="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    .line 154
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , mContactOrgDetails="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    .line 155
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , mAddresses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 145
    return-object v0
.end method
