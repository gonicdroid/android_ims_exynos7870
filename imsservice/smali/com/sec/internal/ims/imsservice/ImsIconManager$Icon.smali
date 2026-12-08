.class public final enum Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;
.super Ljava/lang/Enum;
.source "ImsIconManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsIconManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Icon"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

.field public static final enum VOLTE:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

.field public static final enum VOWIFI:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 80
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    const/4 v1, 0x0

    const-string v2, "VOLTE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOLTE:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    const/4 v2, 0x1

    const-string v3, "VOWIFI"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOWIFI:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    .line 79
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOLTE:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOWIFI:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 79
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;
    .locals 1

    .line 79
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    return-object v0
.end method
