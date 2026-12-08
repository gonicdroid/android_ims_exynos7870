.class Lcom/sec/internal/ims/csh/VideoShareModule$3;
.super Ljava/lang/Object;
.source "VideoShareModule.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/VideoShareModule;->toggleCamera(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VideoShareModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/VideoShareModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/csh/VideoShareModule;

    .line 525
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VideoShareModule$3;->this$0:Lcom/sec/internal/ims/csh/VideoShareModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 532
    invoke-static {}, Lcom/sec/internal/ims/csh/VideoShareModule;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IToggleCamera onFailure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    return-void
.end method

.method public onSuccess()V
    .locals 0

    .line 528
    return-void
.end method
