.class public interface abstract Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;
.super Ljava/lang/Object;
.source "IHttpAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
    }
.end annotation


# static fields
.field public static final IS_ENGG_BIN:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    const-string v0, "false"

    const-string/jumbo v1, "ro.product_ship"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;->IS_ENGG_BIN:Z

    return-void
.end method


# virtual methods
.method public abstract close()Z
.end method

.method public abstract open(Ljava/lang/String;)Z
.end method

.method public abstract request()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;
.end method

.method public abstract setContext(Landroid/content/Context;)V
.end method

.method public abstract setHeaders(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract setNetwork(Landroid/net/Network;)V
.end method

.method public abstract setParams(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
