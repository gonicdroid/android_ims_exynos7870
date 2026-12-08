.class public Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;
.super Ljava/lang/Object;
.source "VshSessionEstablishedEvent.java"


# instance fields
.field public mResolution:Lcom/sec/internal/ims/csh/VshResolution;

.field public mSessionId:I


# direct methods
.method public constructor <init>(ILcom/sec/internal/ims/csh/VshResolution;)V
    .locals 0
    .param p1, "sessionId"    # I
    .param p2, "resolution"    # Lcom/sec/internal/ims/csh/VshResolution;

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mSessionId:I

    .line 12
    iput-object p2, p0, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mResolution:Lcom/sec/internal/ims/csh/VshResolution;

    .line 13
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VshSessionEstablishedEvent [mSessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mSessionId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mResolution="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/csh/event/VshSessionEstablishedEvent;->mResolution:Lcom/sec/internal/ims/csh/VshResolution;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
