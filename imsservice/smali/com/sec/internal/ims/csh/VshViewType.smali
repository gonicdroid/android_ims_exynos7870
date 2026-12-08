.class public final enum Lcom/sec/internal/ims/csh/VshViewType;
.super Ljava/lang/Enum;
.source "VshViewType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/csh/VshViewType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/csh/VshViewType;

.field public static final enum LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

.field public static final enum REMOTE:Lcom/sec/internal/ims/csh/VshViewType;


# instance fields
.field private final mType:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 22
    new-instance v0, Lcom/sec/internal/ims/csh/VshViewType;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "LOCAL"

    invoke-direct {v0, v3, v1, v2}, Lcom/sec/internal/ims/csh/VshViewType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/csh/VshViewType;->LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

    .line 23
    new-instance v0, Lcom/sec/internal/ims/csh/VshViewType;

    const/4 v3, 0x2

    const-string v4, "REMOTE"

    invoke-direct {v0, v4, v2, v3}, Lcom/sec/internal/ims/csh/VshViewType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/csh/VshViewType;->REMOTE:Lcom/sec/internal/ims/csh/VshViewType;

    .line 20
    new-array v0, v3, [Lcom/sec/internal/ims/csh/VshViewType;

    sget-object v3, Lcom/sec/internal/ims/csh/VshViewType;->LOCAL:Lcom/sec/internal/ims/csh/VshViewType;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/csh/VshViewType;->REMOTE:Lcom/sec/internal/ims/csh/VshViewType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/csh/VshViewType;->$VALUES:[Lcom/sec/internal/ims/csh/VshViewType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 28
    iput p3, p0, Lcom/sec/internal/ims/csh/VshViewType;->mType:I

    .line 29
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/csh/VshViewType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 20
    const-class v0, Lcom/sec/internal/ims/csh/VshViewType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/csh/VshViewType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/csh/VshViewType;
    .locals 1

    .line 20
    sget-object v0, Lcom/sec/internal/ims/csh/VshViewType;->$VALUES:[Lcom/sec/internal/ims/csh/VshViewType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/csh/VshViewType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/csh/VshViewType;

    return-object v0
.end method
