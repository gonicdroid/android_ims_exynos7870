.class Lcom/sec/internal/ims/csh/VshBinderFuntions$2;
.super Ljava/lang/Object;
.source "VshBinderFuntions.java"

# interfaces
.implements Lcom/sec/internal/ims/csh/ICshSuccessCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/csh/VshBinderFuntions;->close(JLandroid/view/Surface;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/csh/VshBinderFuntions;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/csh/VshBinderFuntions;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/csh/VshBinderFuntions;

    .line 101
    iput-object p1, p0, Lcom/sec/internal/ims/csh/VshBinderFuntions$2;->this$0:Lcom/sec/internal/ims/csh/VshBinderFuntions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure()V
    .locals 2

    .line 109
    invoke-static {}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "resetVshVideoDisplayresetVshVideoDisplay onFailure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 104
    invoke-static {}, Lcom/sec/internal/ims/csh/VshBinderFuntions;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "resetVshVideoDisplay onSuccess"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-void
.end method
