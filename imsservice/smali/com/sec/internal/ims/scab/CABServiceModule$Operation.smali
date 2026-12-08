.class public final enum Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
.super Ljava/lang/Enum;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/CABServiceModule$Operation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

.field public static final enum DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

.field public static final enum FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

.field public static final enum GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

.field public static final enum PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

.field public static final enum PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1729
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    const/4 v1, 0x0

    const-string v2, "FULL_PUT"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1730
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    const/4 v2, 0x1

    const-string v3, "PARTIAL_PUT_ADD"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1731
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    const/4 v3, 0x2

    const-string v4, "PARTIAL_PUT_MODIFY"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1732
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    const/4 v4, 0x3

    const-string v5, "GET"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1733
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    const/4 v5, 0x4

    const-string v6, "DELETE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 1728
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    sget-object v6, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1728
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1728
    const-class v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .locals 1

    .line 1728
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    return-object v0
.end method
