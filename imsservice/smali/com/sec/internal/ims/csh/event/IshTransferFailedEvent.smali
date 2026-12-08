.class public Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;
.super Ljava/lang/Object;
.source "IshTransferFailedEvent.java"


# instance fields
.field public mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public mSessionId:I


# direct methods
.method public constructor <init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V
    .locals 0
    .param p1, "sessionId"    # I
    .param p2, "reason"    # Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;->mSessionId:I

    .line 23
    iput-object p2, p0, Lcom/sec/internal/ims/csh/event/IshTransferFailedEvent;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 24
    return-void
.end method
