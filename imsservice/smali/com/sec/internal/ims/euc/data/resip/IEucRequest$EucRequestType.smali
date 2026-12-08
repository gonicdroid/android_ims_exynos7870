.class public final enum Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;
.super Ljava/lang/Enum;
.source "IEucRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EucRequestType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

.field public static final enum PERSISTENT:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

.field public static final enum VOLATILE:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 33
    new-instance v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    const/4 v1, 0x0

    const-string v2, "VOLATILE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->VOLATILE:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    const/4 v2, 0x1

    const-string v3, "PERSISTENT"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->PERSISTENT:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    .line 27
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    sget-object v3, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->VOLATILE:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->PERSISTENT:Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->$VALUES:[Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 27
    const-class v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;
    .locals 1

    .line 27
    sget-object v0, Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->$VALUES:[Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/euc/data/resip/IEucRequest$EucRequestType;

    return-object v0
.end method
