.class Lcom/sec/internal/ims/volte2/util/ImsMediaController$2;
.super Ljava/lang/Object;
.source "ImsMediaController.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$OnScanCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/util/ImsMediaController;->onCaptureEvent(Lcom/sec/internal/ims/volte2/data/IMSMediaEvent;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/util/ImsMediaController;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    .line 674
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/util/ImsMediaController$2;->this$0:Lcom/sec/internal/ims/volte2/util/ImsMediaController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 3
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 677
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/ImsMediaController;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inside onScanCompleted() : path="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 678
    return-void
.end method
