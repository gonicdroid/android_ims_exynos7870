.class public final enum Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
.super Ljava/lang/Enum;
.source "CABJanskyDBAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Role"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

.field public static final enum PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

.field public static final enum SECONDARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 483
    new-instance v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    const/4 v1, 0x0

    const-string v2, "PRIMARY"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    new-instance v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    const/4 v2, 0x1

    const-string v3, "SECONDARY"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->SECONDARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    new-instance v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    const/4 v3, 0x2

    const-string v4, "UNKNOWN"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 482
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    sget-object v4, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->SECONDARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->$VALUES:[Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 482
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 482
    const-class v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .locals 1

    .line 482
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->$VALUES:[Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-object v0
.end method
