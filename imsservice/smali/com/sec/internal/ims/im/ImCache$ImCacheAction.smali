.class public final enum Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
.super Ljava/lang/Enum;
.source "ImCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImCacheAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

.field public static final enum DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

.field public static final enum INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

.field public static final enum UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 131
    new-instance v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    const/4 v1, 0x0

    const-string v2, "UPDATED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 132
    new-instance v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    const/4 v2, 0x1

    const-string v3, "INSERTED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 133
    new-instance v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    const/4 v3, 0x2

    const-string v4, "DELETED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 130
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    sget-object v4, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->$VALUES:[Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 130
    const-class v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .locals 1

    .line 130
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->$VALUES:[Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    return-object v0
.end method
