.class public final enum Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;
.super Ljava/lang/Enum;
.source "RrcConnectionEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RrcEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

.field public static final enum REJECTED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

.field public static final enum TIMER_EXPIRED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 5
    new-instance v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    const/4 v1, 0x0

    const-string v2, "REJECTED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->REJECTED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    .line 6
    new-instance v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    const/4 v2, 0x1

    const-string v3, "TIMER_EXPIRED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->TIMER_EXPIRED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    .line 4
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    sget-object v3, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->REJECTED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->TIMER_EXPIRED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->$VALUES:[Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 4
    const-class v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;
    .locals 1

    .line 4
    sget-object v0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->$VALUES:[Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    return-object v0
.end method
