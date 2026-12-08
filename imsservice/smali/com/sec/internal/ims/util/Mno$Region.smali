.class public final enum Lcom/sec/internal/ims/util/Mno$Region;
.super Ljava/lang/Enum;
.source "Mno.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/Mno;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Region"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/util/Mno$Region;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum AFRICA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum END_OF_REGION:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum EUROPE:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum GCF:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum MIDDLE_EAST:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum NORTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum OCEANIA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum SOUTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum SOUTH_EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

.field public static final enum SOUTH_WEST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 39
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v1, 0x0

    const-string v2, "GCF"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->GCF:Lcom/sec/internal/ims/util/Mno$Region;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v2, 0x1

    const-string v3, "EAST_ASIA"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 41
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v3, 0x2

    const-string v4, "SOUTH_EAST_ASIA"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 42
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v4, 0x3

    const-string v5, "SOUTH_WEST_ASIA"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_WEST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 43
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v5, 0x4

    const-string v6, "MIDDLE_EAST"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->MIDDLE_EAST:Lcom/sec/internal/ims/util/Mno$Region;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v6, 0x5

    const-string v7, "EUROPE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->EUROPE:Lcom/sec/internal/ims/util/Mno$Region;

    .line 45
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v7, 0x6

    const-string v8, "NORTH_AMERICA"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->NORTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 46
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/4 v8, 0x7

    const-string v9, "SOUTH_AMERICA"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/16 v9, 0x8

    const-string v10, "AFRICA"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->AFRICA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/16 v10, 0x9

    const-string v11, "OCEANIA"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->OCEANIA:Lcom/sec/internal/ims/util/Mno$Region;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/util/Mno$Region;

    const/16 v11, 0xa

    const-string v12, "END_OF_REGION"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/util/Mno$Region;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->END_OF_REGION:Lcom/sec/internal/ims/util/Mno$Region;

    .line 37
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/sec/internal/ims/util/Mno$Region;

    sget-object v12, Lcom/sec/internal/ims/util/Mno$Region;->GCF:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v12, v0, v1

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_EAST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_WEST_ASIA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->MIDDLE_EAST:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->EUROPE:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->NORTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->SOUTH_AMERICA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->AFRICA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->OCEANIA:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/util/Mno$Region;->END_OF_REGION:Lcom/sec/internal/ims/util/Mno$Region;

    aput-object v1, v0, v11

    sput-object v0, Lcom/sec/internal/ims/util/Mno$Region;->$VALUES:[Lcom/sec/internal/ims/util/Mno$Region;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno$Region;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 37
    const-class v0, Lcom/sec/internal/ims/util/Mno$Region;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/Mno$Region;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/util/Mno$Region;
    .locals 1

    .line 37
    sget-object v0, Lcom/sec/internal/ims/util/Mno$Region;->$VALUES:[Lcom/sec/internal/ims/util/Mno$Region;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/util/Mno$Region;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/util/Mno$Region;

    return-object v0
.end method
