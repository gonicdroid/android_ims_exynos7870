.class public final enum Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
.super Ljava/lang/Enum;
.source "PendingLineStatusType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field public static final enum APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field public static final enum CANCELLED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final enum PENDING:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field public static final enum REJECTED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field public static final enum TIME_OUT:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

.field private static final sLookup:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final typeName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 13
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    const/4 v1, 0x0

    const-string v2, "PENDING"

    const-string/jumbo v3, "pending"

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->PENDING:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 18
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    const/4 v2, 0x1

    const-string v3, "APPROVED"

    const-string v4, "approved"

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 23
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    const/4 v3, 0x2

    const-string v4, "TIME_OUT"

    const-string/jumbo v5, "timeout"

    invoke-direct {v0, v4, v3, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->TIME_OUT:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 28
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    const/4 v4, 0x3

    const-string v5, "REJECTED"

    const-string/jumbo v6, "rejected"

    invoke-direct {v0, v5, v4, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->REJECTED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 33
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    const/4 v5, 0x4

    const-string v6, "CANCELLED"

    const-string v7, "cancelled"

    invoke-direct {v0, v6, v5, v7}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->CANCELLED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 9
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->PENDING:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    aput-object v6, v0, v1

    sget-object v6, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->APPROVED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    aput-object v6, v0, v2

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->TIME_OUT:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    aput-object v2, v0, v3

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->REJECTED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    aput-object v2, v0, v4

    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->CANCELLED:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    aput-object v2, v0, v5

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->$VALUES:[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 35
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->LOG_TAG:Ljava/lang/String;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->sLookup:Ljava/util/Map;

    .line 42
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->values()[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    move-result-object v0

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, v0, v1

    .line 43
    .local v3, "type":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    sget-object v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->sLookup:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->getTypeName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .end local v3    # "type":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 45
    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p3, "typeName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 48
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->typeName:Ljava/lang/String;

    .line 49
    return-void
.end method

.method public static get(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    .locals 4
    .param p0, "typeName"    # Ljava/lang/String;

    .line 65
    const/4 v0, 0x0

    .line 66
    .local v0, "type":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    if-eqz p0, :cond_0

    .line 67
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->sLookup:Ljava/util/Map;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    .line 68
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get: pending line status type, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_0
    if-nez v0, :cond_1

    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->PENDING:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 9
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;
    .locals 1

    .line 9
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->$VALUES:[Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;

    return-object v0
.end method


# virtual methods
.method public getTypeName()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->typeName:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/PendingLineStatusType;->typeName:Ljava/lang/String;

    return-object v0
.end method
