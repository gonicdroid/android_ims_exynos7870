.class public final enum Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;
.super Ljava/lang/Enum;
.source "EucSendResponseStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/euc/data/EucSendResponseStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Status"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

.field public static final enum FAILURE_INTERNAL:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

.field public static final enum FAILURE_NETWORK:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

.field public static final enum SUCCESS:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 27
    new-instance v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    const/4 v1, 0x0

    const-string v2, "SUCCESS"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->SUCCESS:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    .line 31
    new-instance v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    const/4 v2, 0x1

    const-string v3, "FAILURE_INTERNAL"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->FAILURE_INTERNAL:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    .line 35
    new-instance v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    const/4 v3, 0x2

    const-string v4, "FAILURE_NETWORK"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->FAILURE_NETWORK:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    .line 23
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    sget-object v4, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->SUCCESS:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->FAILURE_INTERNAL:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->FAILURE_NETWORK:Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->$VALUES:[Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 23
    const-class v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;
    .locals 1

    .line 23
    sget-object v0, Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->$VALUES:[Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/euc/data/EucSendResponseStatus$Status;

    return-object v0
.end method
