.class public Lcom/sec/internal/ims/scab/Contact$ContactEmail;
.super Ljava/lang/Object;
.source "Contact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/Contact;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ContactEmail"
.end annotation


# instance fields
.field public mLabel:Ljava/lang/String;

.field public mPref:Ljava/lang/String;

.field public mType:Ljava/lang/String;

.field public mUri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    .line 74
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    .line 75
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    .line 78
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "email"    # Ljava/lang/String;
    .param p2, "eType"    # Ljava/lang/String;
    .param p3, "label"    # Ljava/lang/String;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    .line 73
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    .line 74
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    .line 75
    iput-object v0, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    .line 81
    iput-object p1, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    .line 82
    iput-object p2, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    .line 83
    iput-object p3, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    .line 84
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[uri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", label: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pref: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
