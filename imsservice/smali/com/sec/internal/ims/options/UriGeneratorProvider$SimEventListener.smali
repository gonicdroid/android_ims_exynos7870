.class Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;
.super Lcom/sec/internal/ims/imsservice/ISimEventListener;
.source "UriGeneratorProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/UriGeneratorProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ISimEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;Lcom/sec/internal/ims/options/UriGeneratorProvider$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/UriGeneratorProvider;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/UriGeneratorProvider$1;

    .line 248
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;-><init>(Lcom/sec/internal/ims/options/UriGeneratorProvider;)V

    return-void
.end method


# virtual methods
.method public onReady(IZ)V
    .locals 3
    .param p1, "subId"    # I
    .param p2, "absent"    # Z

    .line 251
    invoke-static {}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReady: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " absent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    if-eqz p2, :cond_0

    .line 253
    return-void

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v0}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/options/UriGeneratorProvider$SimEventListener;->this$0:Lcom/sec/internal/ims/options/UriGeneratorProvider;

    invoke-static {v2}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$500(Lcom/sec/internal/ims/options/UriGeneratorProvider;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/options/UriGeneratorProvider;->access$700(Lcom/sec/internal/ims/options/UriGeneratorProvider;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    return-void
.end method
