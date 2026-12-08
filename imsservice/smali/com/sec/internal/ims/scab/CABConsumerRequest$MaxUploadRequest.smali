.class public Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;
.super Ljava/lang/Object;
.source "CABConsumerRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABConsumerRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MaxUploadRequest"
.end annotation


# instance fields
.field public mRanges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;"
        }
    .end annotation
.end field

.field public mRequestId:I


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .param p1, "requestId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;)V"
        }
    .end annotation

    .line 164
    .local p2, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput p1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;->mRequestId:I

    .line 166
    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;->mRanges:Ljava/util/List;

    .line 167
    return-void
.end method
