.class public Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;
.super Ljava/lang/Object;
.source "ByteArrayWriter.java"


# instance fields
.field private final buffer:[B

.field private curPosition:I


# direct methods
.method public constructor <init>(I)V
    .locals 2
    .param p1, "length"    # I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->curPosition:I

    .line 13
    if-lez p1, :cond_0

    .line 17
    new-array v0, p1, [B

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->buffer:[B

    .line 18
    return-void

    .line 14
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The length must be greater then 0."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getResult()[B
    .locals 3

    .line 46
    iget v0, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->curPosition:I

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->buffer:[B

    array-length v2, v1

    if-ne v0, v2, :cond_0

    .line 49
    return-object v1

    .line 47
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The result is not completed yet."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public write([B)V
    .locals 5
    .param p1, "item"    # [B

    .line 26
    if-eqz p1, :cond_2

    .line 30
    array-length v0, p1

    .line 32
    .local v0, "itemLen":I
    iget v1, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->curPosition:I

    add-int v2, v1, v0

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->buffer:[B

    array-length v4, v3

    if-gt v2, v4, :cond_1

    .line 36
    if-lez v0, :cond_0

    .line 37
    const/4 v2, 0x0

    invoke-static {p1, v2, v3, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    iget v1, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->curPosition:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/sec/internal/ims/entitlement/util/ByteArrayWriter;->curPosition:I

    .line 40
    :cond_0
    return-void

    .line 33
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "The buffer is overflowed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 27
    .end local v0    # "itemLen":I
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The item must be not null."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
