.class public abstract Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;
.super Lcom/sec/internal/ims/im/FtMessage$Builder;
.source "FtHttpOutgoingMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<",
        "TT;>;>",
        "Lcom/sec/internal/ims/im/FtMessage$Builder<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 79
    .local p0, "this":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;, "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<TT;>;"
    invoke-direct {p0}, Lcom/sec/internal/ims/im/FtMessage$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    .locals 1

    .line 82
    .local p0, "this":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;, "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<TT;>;"
    new-instance v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;-><init>(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;)V

    return-object v0
.end method

.method public bridge synthetic build()Lcom/sec/internal/ims/im/FtMessage;
    .locals 1

    .line 79
    .local p0, "this":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;, "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder<TT;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->build()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    move-result-object v0

    return-object v0
.end method
