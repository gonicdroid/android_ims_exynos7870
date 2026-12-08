.class public final enum Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;
.super Ljava/lang/Enum;
.source "StartImSessionParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/event/StartImSessionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ServiceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

.field public static final enum NORMAL:Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    new-instance v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->NORMAL:Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    .line 23
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    sget-object v2, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->NORMAL:Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->$VALUES:[Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 23
    const-class v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;
    .locals 1

    .line 23
    sget-object v0, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->$VALUES:[Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    return-object v0
.end method
