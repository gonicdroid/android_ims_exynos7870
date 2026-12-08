.class public final enum Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
.super Ljava/lang/Enum;
.source "NetworkEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/net/NetworkEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VopsState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/net/NetworkEvent$VopsState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

.field public static final enum DISABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

.field public static final enum ENABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

.field public static final enum KEEP:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 30
    new-instance v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    const/4 v1, 0x0

    const-string v2, "KEEP"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->KEEP:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    new-instance v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    const/4 v2, 0x1

    const-string v3, "ENABLED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->ENABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    new-instance v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    const/4 v3, 0x2

    const-string v4, "DISABLED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->DISABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    .line 29
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    sget-object v4, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->KEEP:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->ENABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->DISABLED:Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->$VALUES:[Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 29
    const-class v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/net/NetworkEvent$VopsState;
    .locals 1

    .line 29
    sget-object v0, Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->$VALUES:[Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/net/NetworkEvent$VopsState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/net/NetworkEvent$VopsState;

    return-object v0
.end method
