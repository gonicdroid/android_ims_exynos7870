.class Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator$ManageConnectivityErrorTranslator;
.super Ljava/lang/Object;
.source "NSDSErrorTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/NSDSErrorTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ManageConnectivityErrorTranslator"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static translate(II)I
    .locals 7
    .param p0, "operation"    # I
    .param p1, "nsdsErrorCode"    # I

    .line 187
    const/4 v0, -0x1

    .line 188
    .local v0, "translatedErrorCode":I
    const/16 v1, 0x41e

    const-string v2, "could not translate nsds error code:"

    const/16 v3, 0x457

    const/16 v4, 0x3ec

    const-string v5, "ManageConnectivityErrorTranslator"

    if-eqz p0, :cond_4

    const/4 v6, 0x3

    if-eq p0, v6, :cond_2

    const/4 v1, 0x4

    if-eq p0, v1, :cond_0

    .line 233
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "could not translate operation:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 220
    :cond_0
    if-eq p1, v4, :cond_1

    const/16 v1, 0x405

    if-eq p1, v1, :cond_1

    if-eq p1, v3, :cond_1

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    goto :goto_0

    .line 224
    :cond_1
    const/16 v0, 0x578

    .line 225
    goto :goto_0

    .line 207
    :cond_2
    if-eq p1, v4, :cond_3

    if-eq p1, v1, :cond_3

    if-eq p1, v3, :cond_3

    .line 214
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    goto :goto_0

    .line 211
    :cond_3
    const/16 v0, 0x578

    .line 212
    goto :goto_0

    .line 190
    :cond_4
    if-eq p1, v4, :cond_6

    const/16 v4, 0x3fe

    if-eq p1, v4, :cond_6

    const/16 v4, 0x401

    if-eq p1, v4, :cond_6

    if-eq p1, v1, :cond_5

    if-eq p1, v3, :cond_6

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    goto :goto_0

    .line 198
    :cond_5
    const/16 v0, 0x515

    .line 199
    goto :goto_0

    .line 195
    :cond_6
    const/16 v0, 0x514

    .line 196
    nop

    .line 236
    :goto_0
    return v0
.end method
