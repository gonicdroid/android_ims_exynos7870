.class public final enum Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
.super Ljava/lang/Enum;
.source "MdecAccountManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/mdec/MdecAccountManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProfileUpdateResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

.field public static final enum FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

.field public static final enum NOT_UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

.field public static final enum UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 100
    new-instance v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    const/4 v1, 0x0

    const-string v2, "UPDATED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    new-instance v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    const/4 v2, 0x1

    const-string v3, "NOT_UPDATED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->NOT_UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    new-instance v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    const/4 v3, 0x2

    const-string v4, "FAILED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    .line 99
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    sget-object v4, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->NOT_UPDATED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->$VALUES:[Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 99
    const-class v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;
    .locals 1

    .line 99
    sget-object v0, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->$VALUES:[Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    return-object v0
.end method
