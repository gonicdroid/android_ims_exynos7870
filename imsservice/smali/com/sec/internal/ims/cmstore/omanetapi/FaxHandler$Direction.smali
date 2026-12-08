.class final enum Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;
.super Ljava/lang/Enum;
.source "FaxHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Direction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

.field public static final enum Out:Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 76
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    const/4 v1, 0x0

    const-string v2, "Out"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->Out:Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    .line 75
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->Out:Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    aput-object v2, v0, v1

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->$VALUES:[Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 75
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 75
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;
    .locals 1

    .line 75
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->$VALUES:[Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/omanetapi/FaxHandler$Direction;

    return-object v0
.end method
