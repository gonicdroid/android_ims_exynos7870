.class Lcom/sec/internal/ims/csh/ImageShare$DefaultState;
.super Lcom/sec/internal/ims/util/State;
.source "ImageShare.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/csh/ImageShare;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultState"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 127
    invoke-direct {p0}, Lcom/sec/internal/ims/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/csh/ImageShare$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/csh/ImageShare$1;

    .line 127
    invoke-direct {p0}, Lcom/sec/internal/ims/csh/ImageShare$DefaultState;-><init>()V

    return-void
.end method
