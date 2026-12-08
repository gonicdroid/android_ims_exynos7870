.class public final enum Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
.super Ljava/lang/Enum;
.source "ImsIconManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsIconManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "IconVisibility"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

.field public static final enum HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

.field public static final enum SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 84
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const/4 v2, 0x1

    const-string v3, "SHOW"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const/4 v3, 0x2

    const-string v4, "HIDE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 83
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 83
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    .locals 1

    .line 83
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    return-object v0
.end method
