.class public final enum Lcom/sec/internal/ims/util/EmcBsIndication;
.super Ljava/lang/Enum;
.source "EmcBsIndication.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/util/EmcBsIndication;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/util/EmcBsIndication;

.field public static final enum NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

.field public static final enum SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 17
    new-instance v0, Lcom/sec/internal/ims/util/EmcBsIndication;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/util/EmcBsIndication;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 18
    new-instance v0, Lcom/sec/internal/ims/util/EmcBsIndication;

    const/4 v2, 0x1

    const-string v3, "SUPPORTED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/util/EmcBsIndication;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 19
    new-instance v0, Lcom/sec/internal/ims/util/EmcBsIndication;

    const/4 v3, 0x2

    const-string v4, "NOT_SUPPORTED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/util/EmcBsIndication;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    .line 16
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/util/EmcBsIndication;

    sget-object v4, Lcom/sec/internal/ims/util/EmcBsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/util/EmcBsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/util/EmcBsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->$VALUES:[Lcom/sec/internal/ims/util/EmcBsIndication;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static translateEmcbs(I)Lcom/sec/internal/ims/util/EmcBsIndication;
    .locals 1
    .param p0, "emcbs"    # I

    .line 22
    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 23
    sget-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0

    .line 24
    :cond_0
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    .line 25
    sget-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0

    .line 28
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->UNKNOWN:Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/util/EmcBsIndication;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 16
    const-class v0, Lcom/sec/internal/ims/util/EmcBsIndication;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/util/EmcBsIndication;
    .locals 1

    .line 16
    sget-object v0, Lcom/sec/internal/ims/util/EmcBsIndication;->$VALUES:[Lcom/sec/internal/ims/util/EmcBsIndication;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/util/EmcBsIndication;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/util/EmcBsIndication;

    return-object v0
.end method
