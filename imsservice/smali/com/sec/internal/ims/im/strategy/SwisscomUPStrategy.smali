.class public Lcom/sec/internal/ims/im/strategy/SwisscomUPStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;
.source "SwisscomUPStrategy.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 19
    return-void
.end method


# virtual methods
.method public isFtHttpOnlySupported(Z)Z
    .locals 1
    .param p1, "isGroup"    # Z

    .line 23
    const/4 v0, 0x1

    return v0
.end method
