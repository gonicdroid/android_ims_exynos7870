.class public Lcom/sec/internal/ims/entitlement/util/AkaResponse;
.super Ljava/lang/Object;
.source "AkaResponse.java"


# instance fields
.field private final auts:[B

.field private final ck:[B

.field private final ik:[B

.field private final res:[B


# direct methods
.method public constructor <init>([B[B[B[B)V
    .locals 0
    .param p1, "ck"    # [B
    .param p2, "ik"    # [B
    .param p3, "auts"    # [B
    .param p4, "res"    # [B

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ck:[B

    .line 24
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ik:[B

    .line 25
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->auts:[B

    .line 26
    iput-object p4, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->res:[B

    .line 27
    return-void
.end method


# virtual methods
.method public getAuts()[B
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->auts:[B

    return-object v0
.end method

.method public getCk()[B
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ck:[B

    return-object v0
.end method

.method public getIk()[B
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ik:[B

    return-object v0
.end method

.method public getRes()[B
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->res:[B

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AkaResponse [ck="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ck:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ik="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->ik:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", auts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->auts:[B

    .line 65
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", res="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/AkaResponse;->res:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 64
    return-object v0
.end method
