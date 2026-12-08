.class public Lcom/sec/internal/ims/csh/event/CshSessionResult;
.super Ljava/lang/Object;
.source "CshSessionResult.java"


# instance fields
.field public mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

.field public mSessionNumber:I


# direct methods
.method public constructor <init>(ILcom/sec/internal/ims/csh/CshErrorReason;)V
    .locals 0
    .param p1, "number"    # I
    .param p2, "reason"    # Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mSessionNumber:I

    .line 22
    iput-object p2, p0, Lcom/sec/internal/ims/csh/event/CshSessionResult;->mReason:Lcom/sec/internal/ims/csh/CshErrorReason;

    .line 23
    return-void
.end method
