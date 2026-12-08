.class public Lcom/sec/internal/ims/aec/AECHttpController$Response;
.super Ljava/lang/Object;
.source "AECHttpController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECHttpController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Response"
.end annotation


# instance fields
.field private mBody:[B

.field private mHeader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mStatusCode:I

.field final synthetic this$0:Lcom/sec/internal/ims/aec/AECHttpController;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/aec/AECHttpController;ILjava/util/Map;[B)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/aec/AECHttpController;
    .param p2, "statusCode"    # I
    .param p4, "body"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;[B)V"
        }
    .end annotation

    .line 274
    .local p3, "header":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iput-object p1, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->this$0:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    iput p2, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mStatusCode:I

    .line 276
    iput-object p3, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    .line 277
    iput-object p4, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mBody:[B

    .line 279
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->debugPrint()V

    .line 280
    return-void
.end method

.method private debugPrint()V
    .locals 6

    .line 295
    invoke-static {}, Lcom/sec/internal/ims/aec/AECHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mStatusCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->this$0:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-static {v2}, Lcom/sec/internal/ims/aec/AECHttpController;->access$100(Lcom/sec/internal/ims/aec/AECHttpController;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 297
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 298
    invoke-static {}, Lcom/sec/internal/ims/aec/AECHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->this$0:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-static {v1}, Lcom/sec/internal/ims/aec/AECHttpController;->access$100(Lcom/sec/internal/ims/aec/AECHttpController;)I

    move-result v1

    const-string v2, "+++ HTTP Response Header"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 301
    .local v1, "key":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 302
    .local v2, "headerField":Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    iget-object v3, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 306
    .local v4, "value":Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .end local v4    # "value":Ljava/lang/String;
    goto :goto_1

    .line 308
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/aec/AECHttpController;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->this$0:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-static {v5}, Lcom/sec/internal/ims/aec/AECHttpController;->access$100(Lcom/sec/internal/ims/aec/AECHttpController;)I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 309
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "headerField":Ljava/lang/StringBuilder;
    goto :goto_0

    .line 311
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/aec/AECHttpController;->access$000()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->this$0:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-static {v1}, Lcom/sec/internal/ims/aec/AECHttpController;->access$100(Lcom/sec/internal/ims/aec/AECHttpController;)I

    move-result v1

    const-string v2, "--- HTTP Response Header"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 313
    :cond_2
    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mBody:[B

    return-object v0
.end method

.method public getHeader()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 287
    iget-object v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mHeader:Ljava/util/Map;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .line 283
    iget v0, p0, Lcom/sec/internal/ims/aec/AECHttpController$Response;->mStatusCode:I

    return v0
.end method
