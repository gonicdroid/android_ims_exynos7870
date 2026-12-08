.class public final enum Lcom/sec/internal/ims/im/SupportedFeature;
.super Ljava/lang/Enum;
.source "SupportedFeature.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/SupportedFeature;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum GEOLOCATION:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum GROUP_SESSION_MANAGEMENT:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum HTTP_FT:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum IMDN:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum ISCOMPOSING_TYPE:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum MULTIMEDIA:Lcom/sec/internal/ims/im/SupportedFeature;

.field public static final enum TEXT_PLAIN:Lcom/sec/internal/ims/im/SupportedFeature;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 24
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v1, 0x0

    const-string v2, "TEXT_PLAIN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->TEXT_PLAIN:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 29
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v2, 0x1

    const-string v3, "ISCOMPOSING_TYPE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->ISCOMPOSING_TYPE:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v3, 0x2

    const-string v4, "IMDN"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->IMDN:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v4, 0x3

    const-string v5, "HTTP_FT"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->HTTP_FT:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 44
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v5, 0x4

    const-string v6, "GEOLOCATION"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->GEOLOCATION:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v6, 0x5

    const-string v7, "MULTIMEDIA"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->MULTIMEDIA:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/im/SupportedFeature;

    const/4 v7, 0x6

    const-string v8, "GROUP_SESSION_MANAGEMENT"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/SupportedFeature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->GROUP_SESSION_MANAGEMENT:Lcom/sec/internal/ims/im/SupportedFeature;

    .line 19
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/im/SupportedFeature;

    sget-object v8, Lcom/sec/internal/ims/im/SupportedFeature;->TEXT_PLAIN:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v8, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->ISCOMPOSING_TYPE:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->IMDN:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->HTTP_FT:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->GEOLOCATION:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->MULTIMEDIA:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/SupportedFeature;->GROUP_SESSION_MANAGEMENT:Lcom/sec/internal/ims/im/SupportedFeature;

    aput-object v1, v0, v7

    sput-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->$VALUES:[Lcom/sec/internal/ims/im/SupportedFeature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/SupportedFeature;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 19
    const-class v0, Lcom/sec/internal/ims/im/SupportedFeature;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/SupportedFeature;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/SupportedFeature;
    .locals 1

    .line 19
    sget-object v0, Lcom/sec/internal/ims/im/SupportedFeature;->$VALUES:[Lcom/sec/internal/ims/im/SupportedFeature;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/SupportedFeature;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/SupportedFeature;

    return-object v0
.end method
