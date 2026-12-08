.class public Lcom/sec/internal/ims/util/MappingTranslator$Builder;
.super Ljava/lang/Object;
.source "MappingTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/MappingTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<TranslatedType:",
        "Ljava/lang/Object;",
        "ResultType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mMapping:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TTranslatedType;TResultType;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 91
    .local p0, "this":Lcom/sec/internal/ims/util/MappingTranslator$Builder;, "Lcom/sec/internal/ims/util/MappingTranslator$Builder<TTranslatedType;TResultType;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->mMapping:Ljava/util/Map;

    .line 93
    return-void
.end method


# virtual methods
.method public buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "TTranslatedType;TResultType;>;"
        }
    .end annotation

    .line 121
    .local p0, "this":Lcom/sec/internal/ims/util/MappingTranslator$Builder;, "Lcom/sec/internal/ims/util/MappingTranslator$Builder<TTranslatedType;TResultType;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->mMapping:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkState(Z)V

    .line 123
    new-instance v0, Lcom/sec/internal/ims/util/MappingTranslator;

    iget-object v1, p0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->mMapping:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator;-><init>(Ljava/util/Map;Lcom/sec/internal/ims/util/MappingTranslator$1;)V

    return-object v0
.end method

.method public map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTranslatedType;TResultType;)",
            "Lcom/sec/internal/ims/util/MappingTranslator$Builder<",
            "TTranslatedType;TResultType;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 107
    .local p0, "this":Lcom/sec/internal/ims/util/MappingTranslator$Builder;, "Lcom/sec/internal/ims/util/MappingTranslator$Builder<TTranslatedType;TResultType;>;"
    .local p1, "translatedValue":Ljava/lang/Object;, "TTranslatedType;"
    .local p2, "resultValue":Ljava/lang/Object;, "TResultType;"
    const-string/jumbo v0, "translatedValue can\'t be NULL"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->mMapping:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/sec/internal/ims/util/Preconditions;->checkState(Z)V

    .line 110
    iget-object v0, p0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->mMapping:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    return-object p0
.end method
