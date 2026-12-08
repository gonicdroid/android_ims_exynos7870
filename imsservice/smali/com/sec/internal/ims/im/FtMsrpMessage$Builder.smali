.class public abstract Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;
.super Lcom/sec/internal/ims/im/FtMessage$Builder;
.source "FtMsrpMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMsrpMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<",
        "TT;>;>",
        "Lcom/sec/internal/ims/im/FtMessage$Builder<",
        "TT;>;"
    }
.end annotation


# instance fields
.field mRawHandle:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 67
    .local p0, "this":Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;, "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<TT;>;"
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMessage$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Lcom/sec/internal/ims/im/FtMessage;
    .locals 1

    .line 67
    .local p0, "this":Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;, "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<TT;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->build()Lcom/sec/internal/ims/im/FtMsrpMessage;

    move-result-object v0

    return-object v0
.end method

.method public build()Lcom/sec/internal/ims/im/FtMsrpMessage;
    .locals 1

    .line 77
    .local p0, "this":Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;, "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<TT;>;"
    new-instance v0, Lcom/sec/internal/ims/im/FtMsrpMessage;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/FtMsrpMessage;-><init>(Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;)V

    return-object v0
.end method

.method public rawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 71
    .local p0, "this":Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;, "Lcom/sec/internal/ims/im/FtMsrpMessage$Builder<TT;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->mRawHandle:Ljava/lang/Object;

    .line 72
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->self()Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    return-object v0
.end method
