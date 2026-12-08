.class public final enum Lcom/sec/internal/ims/im/ImConfig$FtMech;
.super Ljava/lang/Enum;
.source "ImConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FtMech"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImConfig$FtMech;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImConfig$FtMech;

.field public static final enum HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

.field public static final enum MSRP:Lcom/sec/internal/ims/im/ImConfig$FtMech;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 199
    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;

    const/4 v1, 0x0

    const-string v2, "MSRP"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImConfig$FtMech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;->MSRP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    new-instance v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;

    const/4 v2, 0x1

    const-string v3, "HTTP"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImConfig$FtMech;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    .line 198
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImConfig$FtMech;

    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$FtMech;->MSRP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImConfig$FtMech;->HTTP:Lcom/sec/internal/ims/im/ImConfig$FtMech;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$FtMech;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 198
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImConfig$FtMech;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 198
    const-class v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImConfig$FtMech;
    .locals 1

    .line 198
    sget-object v0, Lcom/sec/internal/ims/im/ImConfig$FtMech;->$VALUES:[Lcom/sec/internal/ims/im/ImConfig$FtMech;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImConfig$FtMech;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImConfig$FtMech;

    return-object v0
.end method
