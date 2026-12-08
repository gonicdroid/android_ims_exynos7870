.class final enum Lcom/sec/internal/ims/ss/MEDIA;
.super Ljava/lang/Enum;
.source "UtConfigData.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/ss/MEDIA;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/ss/MEDIA;

.field public static final enum ALL:Lcom/sec/internal/ims/ss/MEDIA;

.field public static final enum AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

.field public static final enum VIDEO:Lcom/sec/internal/ims/ss/MEDIA;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 81
    new-instance v0, Lcom/sec/internal/ims/ss/MEDIA;

    const/4 v1, 0x0

    const-string v2, "AUDIO"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/ss/MEDIA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/ss/MEDIA;

    const/4 v2, 0x1

    const-string v3, "VIDEO"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/ss/MEDIA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/ss/MEDIA;

    const/4 v3, 0x2

    const-string v4, "ALL"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/ss/MEDIA;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    .line 80
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/ss/MEDIA;

    sget-object v4, Lcom/sec/internal/ims/ss/MEDIA;->AUDIO:Lcom/sec/internal/ims/ss/MEDIA;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/ss/MEDIA;->VIDEO:Lcom/sec/internal/ims/ss/MEDIA;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/ss/MEDIA;->ALL:Lcom/sec/internal/ims/ss/MEDIA;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/ss/MEDIA;->$VALUES:[Lcom/sec/internal/ims/ss/MEDIA;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/ss/MEDIA;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 80
    const-class v0, Lcom/sec/internal/ims/ss/MEDIA;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/MEDIA;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/ss/MEDIA;
    .locals 1

    .line 80
    sget-object v0, Lcom/sec/internal/ims/ss/MEDIA;->$VALUES:[Lcom/sec/internal/ims/ss/MEDIA;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/ss/MEDIA;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/ss/MEDIA;

    return-object v0
.end method
