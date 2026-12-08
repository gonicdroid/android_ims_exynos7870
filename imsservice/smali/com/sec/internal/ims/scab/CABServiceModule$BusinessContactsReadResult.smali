.class public Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;
.super Ljava/lang/Object;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BusinessContactsReadResult"
.end annotation


# instance fields
.field public mNotifyRowId:J

.field public mSuccess:Z


# direct methods
.method public constructor <init>(JZ)V
    .locals 0
    .param p1, "rowId"    # J
    .param p3, "isSuccess"    # Z

    .line 1740
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1741
    iput-wide p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;->mNotifyRowId:J

    .line 1742
    iput-boolean p3, p0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;->mSuccess:Z

    .line 1743
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 1747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BusinessContactsReadResult [mNotifyRowId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;->mNotifyRowId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mSuccess = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;->mSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
