.class final enum Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;
.super Ljava/lang/Enum;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ChatFallbackMech"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

.field public static final enum MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

.field public static final enum NETWORK_INTERWORKING:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

.field public static final enum NONE:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 287
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NONE:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 288
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    const/4 v2, 0x1

    const-string v3, "MESSAGE_REVOCATION"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 289
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    const/4 v3, 0x2

    const-string v4, "NETWORK_INTERWORKING"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NETWORK_INTERWORKING:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 286
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    sget-object v4, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NONE:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NETWORK_INTERWORKING:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 286
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 286
    const-class v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;
    .locals 1

    .line 286
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->$VALUES:[Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    return-object v0
.end method
