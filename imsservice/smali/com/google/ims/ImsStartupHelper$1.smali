.class final Lcom/google/ims/ImsStartupHelper$1;
.super Ljava/lang/Object;
.source "ImsStartupHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ims/ImsStartupHelper;->deferImsFrameworkInit(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 24
    invoke-static {}, Lcom/google/ims/ImsStartupHelper;->ensureInitialized()V

    .line 25
    return-void
.end method
