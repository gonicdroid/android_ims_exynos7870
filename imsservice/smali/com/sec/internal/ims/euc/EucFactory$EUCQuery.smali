.class Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;
.super Ljava/lang/Object;
.source "EucFactory.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/IEucQuery;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/euc/EucFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EUCQuery"
.end annotation


# instance fields
.field private final mDialogMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/euc/data/IDialogData;",
            ">;"
        }
    .end annotation
.end field

.field private mEUCData:Lcom/sec/internal/ims/euc/data/IEucData;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/euc/data/IEucData;)V
    .locals 1
    .param p1, "eucData"    # Lcom/sec/internal/ims/euc/data/IEucData;

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mEUCData:Lcom/sec/internal/ims/euc/data/IEucData;

    .line 278
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    .line 279
    return-void
.end method


# virtual methods
.method public addDialogData(Lcom/sec/internal/ims/euc/data/IDialogData;)V
    .locals 2
    .param p1, "dialog"    # Lcom/sec/internal/ims/euc/data/IDialogData;

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    return-void
.end method

.method public getDialogData(Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/IDialogData;
    .locals 3
    .param p1, "lang"    # Ljava/lang/String;

    .line 293
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/euc/data/IDialogData;

    .line 295
    .local v0, "dialog":Lcom/sec/internal/ims/euc/data/IDialogData;
    if-nez v0, :cond_0

    .line 296
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    const-string v2, "def"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/euc/data/IDialogData;

    .line 299
    :cond_0
    return-object v0
.end method

.method public getEucData()Lcom/sec/internal/ims/euc/data/IEucData;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mEUCData:Lcom/sec/internal/ims/euc/data/IEucData;

    return-object v0
.end method

.method public hasDialog(Ljava/lang/String;)Z
    .locals 1
    .param p1, "lang"    # Ljava/lang/String;

    .line 304
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/sec/internal/ims/euc/data/IDialogData;",
            ">;"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$EUCQuery;->mDialogMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
