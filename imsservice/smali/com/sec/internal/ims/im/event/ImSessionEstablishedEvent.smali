.class public Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;
.super Ljava/lang/Object;
.source "ImSessionEstablishedEvent.java"


# instance fields
.field public mChatId:Ljava/lang/String;

.field public mFeatures:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/sec/internal/ims/im/SupportedFeature;",
            ">;"
        }
    .end annotation
.end field

.field public mRawHandle:Ljava/lang/Object;

.field public mSessionUri:Lcom/sec/ims/util/ImsUri;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/EnumSet;)V
    .locals 0
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "sessionUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/util/EnumSet<",
            "Lcom/sec/internal/ims/im/SupportedFeature;",
            ">;)V"
        }
    .end annotation

    .line 27
    .local p4, "features":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/sec/internal/ims/im/SupportedFeature;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mRawHandle:Ljava/lang/Object;

    .line 29
    iput-object p2, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mChatId:Ljava/lang/String;

    .line 30
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 31
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mFeatures:Ljava/util/EnumSet;

    .line 32
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSessionEstablishedEvent [mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mChatId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSessionUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mFeatures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mFeatures:Ljava/util/EnumSet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
