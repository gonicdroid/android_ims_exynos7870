.class public final enum Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
.super Ljava/lang/Enum;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RetryStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum RETRY_AFTER:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

.field public static final enum RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1718
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v1, 0x0

    const-string v2, "NOTHING"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1719
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v2, 0x1

    const-string v3, "NO_RETRY"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1720
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v3, 0x2

    const-string v4, "RETRY_IMMEDIATE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1721
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v4, 0x3

    const-string v5, "RETRY_WITH_DNS_LOOPKIP"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1722
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v5, 0x4

    const-string v6, "RETRY_WITH_FULL_PUT"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1723
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v6, 0x5

    const-string v7, "RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1725
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v7, 0x6

    const-string v8, "RETRY_AFTER"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_AFTER:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    .line 1717
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    sget-object v8, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NOTHING:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->NO_RETRY:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_DNS_LOOPKIP:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_AFTER:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1717
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1717
    const-class v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .locals 1

    .line 1717
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->$VALUES:[Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    return-object v0
.end method
