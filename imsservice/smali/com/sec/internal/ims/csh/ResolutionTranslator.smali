.class public Lcom/sec/internal/ims/csh/ResolutionTranslator;
.super Ljava/lang/Object;
.source "ResolutionTranslator.java"


# static fields
.field private static final CIF_HEIGHT:I = 0x120

.field private static final CIF_WIDTH:I = 0x160

.field private static final QCIF_HEIGHT:I = 0x90

.field private static final QCIF_WIDTH:I = 0xb0

.field private static final QVGA_HEIGHT:I = 0xf0

.field private static final QVGA_WIDTH:I = 0x140

.field private static final VGA_HEIGHT:I = 0x1e0

.field private static final VGA_WIDTH:I = 0x280

.field private static final translate:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sec/internal/ims/csh/VshResolution;",
            "[",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    .line 29
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->CIF:Lcom/sec/internal/ims/csh/VshResolution;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Integer;

    .line 30
    const/16 v4, 0x160

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/16 v6, 0x120

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v3, v7

    .line 29
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->CIF_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 33
    aput-object v6, v3, v5

    aput-object v4, v3, v7

    .line 32
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->QCIF:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 36
    const/16 v4, 0xb0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const/16 v6, 0x90

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v7

    .line 35
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->QCIF_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 39
    aput-object v6, v3, v5

    aput-object v4, v3, v7

    .line 38
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->VGA:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 42
    const/16 v4, 0x280

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const/16 v6, 0x1e0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v7

    .line 41
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->VGA_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 45
    aput-object v6, v3, v5

    aput-object v4, v3, v7

    .line 44
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->QVGA:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 48
    const/16 v4, 0x140

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const/16 v6, 0xf0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v3, v7

    .line 47
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->QVGA_PORTRAIT:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v3, v2, [Ljava/lang/Integer;

    .line 51
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v5

    aput-object v4, v3, v7

    .line 50
    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    sget-object v1, Lcom/sec/internal/ims/csh/VshResolution;->NONE:Lcom/sec/internal/ims/csh/VshResolution;

    new-array v2, v2, [Ljava/lang/Integer;

    .line 54
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    .line 53
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHeight(Lcom/sec/internal/ims/csh/VshResolution;)I
    .locals 2
    .param p0, "resolution"    # Lcom/sec/internal/ims/csh/VshResolution;

    .line 63
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static getWidth(Lcom/sec/internal/ims/csh/VshResolution;)I
    .locals 2
    .param p0, "resolution"    # Lcom/sec/internal/ims/csh/VshResolution;

    .line 59
    sget-object v0, Lcom/sec/internal/ims/csh/ResolutionTranslator;->translate:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method
