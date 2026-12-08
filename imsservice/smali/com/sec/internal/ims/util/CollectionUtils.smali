.class public Lcom/sec/internal/ims/util/CollectionUtils;
.super Ljava/lang/Object;
.source "CollectionUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/CollectionUtils$Partition;,
        Lcom/sec/internal/ims/util/CollectionUtils$ArrayListMultimap;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createArrayListMultimap()Lcom/sec/internal/ims/util/CollectionUtils$ArrayListMultimap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lcom/sec/internal/ims/util/CollectionUtils$ArrayListMultimap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 39
    new-instance v0, Lcom/sec/internal/ims/util/CollectionUtils$ArrayListMultimap;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/CollectionUtils$ArrayListMultimap;-><init>()V

    return-object v0
.end method

.method public static partition(Ljava/util/List;I)Lcom/sec/internal/ims/util/CollectionUtils$Partition;
    .locals 1
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;I)",
            "Lcom/sec/internal/ims/util/CollectionUtils$Partition<",
            "TT;>;"
        }
    .end annotation

    .line 76
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    new-instance v0, Lcom/sec/internal/ims/util/CollectionUtils$Partition;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/util/CollectionUtils$Partition;-><init>(Ljava/util/List;I)V

    return-object v0
.end method
